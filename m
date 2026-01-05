From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versatiles: 2.0.1 -> 3.1.0
Date: Mon, 05 Jan 2026 16:12:19 +0000
Message-ID: <475868.rc2662035056@nixpkgs.nixlore.dev>
In-Reply-To: <475868.patch.6d580b39f846@nixpkgs.nixlore.dev>
References: <475868@nixpkgs.nixlore.dev> <475868.patch.6d580b39f846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475868#discussion_r2662035056
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
> @@ -6,16 +6,16 @@
>  
>  rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
Consider switching to the `finalAttrs` pattern.
