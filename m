From: "govindsi" <govindsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.morse-driver: init at 1.16.4
Date: Thu, 06 Nov 2025 03:16:17 +0000
Message-ID: <458358.rc2497014883@nixpkgs.nixlore.dev>
In-Reply-To: <458358.rc2491651352@nixpkgs.nixlore.dev>
References: <458358@nixpkgs.nixlore.dev> <458358.rc2491651352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458358#discussion_r2497014883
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

The current upstream version has minor compatibility issues with
kernel 6.12, 6.17, and later. Once upstream adapts, this patch can
be removed.
