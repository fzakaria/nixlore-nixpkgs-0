From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Tue, 20 Jan 2026 03:33:23 +0000
Message-ID: <479404.rc2706633582@nixpkgs.nixlore.dev>
In-Reply-To: <479404.rc2704481706@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.rc2704481706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2706633582
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "openarc";
> +  version = "1.3.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/flowerysong/OpenARC/releases/download/v${finalAttrs.version}/openarc-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-amjs9jNVBEOGSMk5MCltHC8Vqa2QmW0lgY50XI698rw=";
> +  };

Good catch. Fixed.
