From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet: init at 6.0
Date: Fri, 13 Nov 2026 17:12:27 +0000
Message-ID: <571525.rc4566350336@nixpkgs.nixlore.dev>
In-Reply-To: <571525.rc4235322442@nixpkgs.nixlore.dev>
References: <571525@nixpkgs.nixlore.dev> <571525.rc4235322442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571525#discussion_r4566350336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sweet/package.nix b/pkgs/by-name/sw/sweet/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  stdenvNoCC.mkDerivation
> +  (finalAttrs: {
> +    inherit pname;
> +    version = "6.0";
> +
> +    srcs = [
> +      (fetchurl {

sigh .... what are people doing?! okay, whatever. We cannot fix this on our side.
