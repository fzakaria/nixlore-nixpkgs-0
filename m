From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-pass-cli: 2.7.0 -> 2.7.1
Date: Wed, 18 Nov 2026 22:44:45 +0000
Message-ID: <529921.rc4621891783@nixpkgs.nixlore.dev>
In-Reply-To: <529921.patch.13039096c6de@nixpkgs.nixlore.dev>
References: <529921@nixpkgs.nixlore.dev> <529921.patch.13039096c6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529921#discussion_r4621891783
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -1,49 +1,53 @@
> [...]
>  
> -stdenv.mkDerivation (finalAttrs: {
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "proton-pass-cli";
> -  version = "2.7.0";
> +  version = "2.7.1";
>  
> -  __structuredAttrs = true;

Keep `__structuredAttrs`. AFAIK, it's not on by default for `buildRustPlatform` (`strictDeps` is though).
