From: "mmfallacy" <mmfallacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omniwm: init at 0.6.3
Date: Sun, 16 Aug 2026 12:11:47 +0000
Message-ID: <553034.rc3791713907@nixpkgs.nixlore.dev>
In-Reply-To: <553034.rc3789986319@nixpkgs.nixlore.dev>
References: <553034@nixpkgs.nixlore.dev> <553034.rc3789986319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553034#discussion_r3791713907
X-GitHub-Login: mmfallacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omniwm/package.nix b/pkgs/by-name/om/omniwm/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  fetchurl,
> +  libarchive,
> +  lib,
> +  stdenvNoCC,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: rec {
> +  pname = "OmniWM";
> +  version = "0.4.7.4";

lemme update the omniwm i use to check
