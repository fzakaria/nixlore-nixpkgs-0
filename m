From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Refactor common writing code into writeImageStream
Date: Wed, 07 Jan 2026 22:45:43 +0000
Message-ID: <453923.rc2670303465@nixpkgs.nixlore.dev>
In-Reply-To: <453923.rc2665121926@nixpkgs.nixlore.dev>
References: <453923@nixpkgs.nixlore.dev> <453923.rc2665121926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453923#discussion_r2670303465
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -1508,6 +1516,81 @@ The environment in the image doesn't match `nix-shell` or `nix-build` exactly, a
>  
>    _Default value:_ `null`.
>  
> +## writeImageStream {#ssec-pkgs-dockerTools-writeImageStream}
> +
> +`writeImageStream` takes an executable that outputs an image stream (e.g. `streamLayeredImage`, `streamNixShellImage`) and writes a Docker-compatible repository tarball with optional compression.
> +
> +This is preferred over helpers that create an image stream internally and return its compressor derivation (e.g. `buildLayeredImage`, `buildNixShellImage`) because streams can be composed with overrides.

Changed the text with this suggestion.
