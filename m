From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draupnir: add patch for package-lock.json
Date: Mon, 13 Jul 2026 14:24:36 +0000
Message-ID: <540955.rc3571433563@nixpkgs.nixlore.dev>
In-Reply-To: <540955.patch.bed958b104e3@nixpkgs.nixlore.dev>
References: <540955@nixpkgs.nixlore.dev> <540955.patch.bed958b104e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540955#discussion_r3571433563
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -13,6 +13,7 @@
>    cctools,
>    nixosTests,
>    nix-update-script,
> +  fetchpatch2

```suggestion
  fetchpatch2,
```
Or run `nixfmt`
