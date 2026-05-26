From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rawpy: 0.26.1 -> 0.27.0
Date: Tue, 26 May 2026 15:25:56 +0000
Message-ID: <521586.rc3304896226@nixpkgs.nixlore.dev>
In-Reply-To: <521586.rc3262476391@nixpkgs.nixlore.dev>
References: <521586@nixpkgs.nixlore.dev> <521586.rc3262476391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521586#discussion_r3304896226
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rawpy/default.nix b/pkgs/development/python-modules/rawpy/default.nix
> @@ -56,6 +56,11 @@ buildPythonPackage (finalAttrs: {
>      RAWPY_USE_SYSTEM_LIBRAW = 1;
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"cmake",' ""
> +  '';
> +

Ok thanks for the clarification. Can you leave a comment explaining just that please?
