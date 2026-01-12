From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/determinatesystems: handle team with external membership
Date: Mon, 12 Jan 2026 15:44:18 +0000
Message-ID: <478805.rc2682839373@nixpkgs.nixlore.dev>
In-Reply-To: <478805.patch.b44931626b86@nixpkgs.nixlore.dev>
References: <478805@nixpkgs.nixlore.dev> <478805.patch.b44931626b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478805#discussion_r2682839373
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootspec/package.nix b/pkgs/by-name/bo/bootspec/package.nix
> @@ -23,7 +23,6 @@ rustPlatform.buildRustPackage rec {
>      description = "Implementation of RFC-0125's datatype and synthesis tooling";
>      homepage = "https://github.com/DeterminateSystems/bootspec";
>      license = lib.licenses.mit;
> -    teams = [ lib.teams.determinatesystems ];

```suggestion
    maintainers = [ lib.maintainers.cole-h ];
```
