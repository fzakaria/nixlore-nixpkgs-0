From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utpm: 0-unstable-2024-12-17 -> 0.2.0
Date: Mon, 11 Aug 2025 13:54:17 +0000
Message-ID: <431420.rc2266853354@nixpkgs.nixlore.dev>
In-Reply-To: <431420.patch.bdb07037deb8@nixpkgs.nixlore.dev>
References: <431420@nixpkgs.nixlore.dev> <431420.patch.bdb07037deb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431420#discussion_r2266853354
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
> @@ -5,19 +5,19 @@
> [...]
>  }:
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "utpm";
> -  version = "0-unstable-2024-12-17";
> -
> -  cargoHash = "sha256-fqGxor2PgsQemnPNoZkgNUNc7yRg2eqHTLzJAVpt6+8=";
> +  version = "v0.2.0";

```suggestion
  version = "0.2.0";
```
