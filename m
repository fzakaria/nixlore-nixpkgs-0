From: "govindsi" <govindsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Thu, 13 Nov 2025 06:33:33 +0000
Message-ID: <458358.rc2521801220@nixpkgs.nixlore.dev>
In-Reply-To: <458358.rc2491651352@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev> <458358.rc2491651352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#discussion_r2521801220
X-GitHub-Login: govindsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/morse-driver/default.nix b/pkgs/os-specific/linux/morse-driver/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    repo = "morse_driver";
> +    rev = "33f0092d5c859d8589b99c6e9a77abc58c093648";
> +    hash = "sha256-VNw5OdxkP8GltYU2kDYdBUGKWIlPhr3tkzqtW+3MigE=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [
> +    ./0001-fix-resolve-build-issues-with-latest-Linux-kernels-6.patch

@alyssais does this looks ok? 
The upstream submitted patch will be merged in a later Morse driver version, and for now it is fetching the submitted version.
