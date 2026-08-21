From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinx-markdown-builder: 0.6.10 -> 0.6.11
Date: Fri, 21 Aug 2026 07:50:11 +0000
Message-ID: <554959.rc3828397800@nixpkgs.nixlore.dev>
In-Reply-To: <554959.patch.2e54635ad7ca@nixpkgs.nixlore.dev>
References: <554959@nixpkgs.nixlore.dev> <554959.patch.2e54635ad7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554959#discussion_r3828397800
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-markdown-builder/default.nix b/pkgs/development/python-modules/sphinx-markdown-builder/default.nix
> @@ -17,31 +17,27 @@
> [...]
> +    tag = finalAttrs.version;
>      hash = "sha256-PFGatmgQsoCCMjT3KoNmqmB77ZfdxE1tACV/8pGJmqg=";
>    };
>  
> -  build-system = [
> -    setuptools
> -  ];
> +  build-system = [ setuptools ];

I agree with the `finalAttrs` change, but I personally don't like folding single-item lists like this as IMO it makes the code less readable and consistent.
