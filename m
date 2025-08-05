From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chataigne: init at 1.9.24
Date: Tue, 05 Aug 2025 19:05:50 +0000
Message-ID: <429215.rc2255113432@nixpkgs.nixlore.dev>
In-Reply-To: <429215.patch.c656e00a21df@nixpkgs.nixlore.dev>
References: <429215@nixpkgs.nixlore.dev> <429215.patch.c656e00a21df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429215#discussion_r2255113432
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chataigne/package.nix b/pkgs/by-name/ch/chataigne/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +      aarch64-linux = {
> +        # compiled with QEMU -cpu max:cortex-a53
> +        # using cpuinfo https://github.com/pguyot/arm-runner-action/blob/main/cpuinfo/raspberrypi_zero2_w_arm64
> +        arch = "linux-aarch64";
> +        ext = "AppImage";
> +        hash = "sha256-x/70U6JmN/x502PuO0uTlI8HXw5kBKcw8IvnFCygS18=";
> +      };
> +      armv6l-linux = { # lib.systems.examples.raspberryPi

Should I use `armv7l-linux` here?
https://github.com/NixOS/nixpkgs/blob/be57485ffffe9398e2e58ae3f4d7608f55a8796d/pkgs/applications/editors/vscode/vscodium.nix#L15-L23

Or both?
https://github.com/NixOS/nixpkgs/blob/0a64adcbfccee8e0662fc17c9b12a4e32ee3e7c6/pkgs/development/compilers/semeru-bin/generate-sources.py#L17
