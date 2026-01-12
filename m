From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/determinatesystems: handle team with external membership
Date: Mon, 12 Jan 2026 15:44:52 +0000
Message-ID: <478805.rc2682841633@nixpkgs.nixlore.dev>
In-Reply-To: <478805.patch.b44931626b86@nixpkgs.nixlore.dev>
References: <478805@nixpkgs.nixlore.dev> <478805.patch.b44931626b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478805#discussion_r2682841633
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zp/zpool-auto-expand-partitions/package.nix b/pkgs/by-name/zp/zpool-auto-expand-partitions/package.nix
> @@ -41,7 +41,6 @@ rustPlatform.buildRustPackage rec {
>      description = "Tool that aims to expand all partitions in a specified zpool to fill the available space";
>      homepage = "https://github.com/DeterminateSystems/zpool-auto-expand-partitions";
>      license = lib.licenses.asl20;
> -    teams = [ lib.teams.determinatesystems ];

```suggestion
    maintainers = [ lib.maintainers.cole-h ];
```
