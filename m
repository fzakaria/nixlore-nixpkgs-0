From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Sun, 09 Nov 2025 20:26:39 +0000
Message-ID: <458241.rc2508306926@nixpkgs.nixlore.dev>
In-Reply-To: <458241.rc2508298904@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev> <458241.rc2508298904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#discussion_r2508306926
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -35,7 +54,10 @@ buildPythonPackage rec {
>      hash = "sha256-JXfqZTf26kl2P0OMAw/aTdjQaGtdyTpNnhRPlwMiZNw=";
>    };
>  
> -  patches = [ ./use-system-libs.patch ];
> +  patches = [
> +    ./use-system-libs.patch
> +  ];

Fixed. (It was a leftover from when I was trying to fix the issue by patching curl-cffi)
