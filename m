From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aonsoku: 0.9.1 -> 0.10.2
Date: Sun, 01 Feb 2026 00:48:15 +0000
Message-ID: <473896.rc2750298319@nixpkgs.nixlore.dev>
In-Reply-To: <473896.patch.ef639063db02@nixpkgs.nixlore.dev>
References: <473896@nixpkgs.nixlore.dev> <473896.patch.ef639063db02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473896#discussion_r2750298319
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
> @@ -1,68 +1,112 @@
> [...]
> +  copyDesktopItems,
>  }:
> -rustPlatform.buildRustPackage (finalAttrs: {
> +
> +stdenv.mkDerivation rec {
>    pname = "aonsoku";
> -  version = "0.9.1";
> +  version = "0.10.2";

0.11.0 has been released, it would be nice to update. 

Also agree with Sandro, why did you replace finalAttrs with rec?
