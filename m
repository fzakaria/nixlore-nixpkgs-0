From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.inky: init at 2.3.0
Date: Fri, 30 Jan 2026 08:16:07 +0000
Message-ID: <482926.rc2745137038@nixpkgs.nixlore.dev>
In-Reply-To: <482926.patch.e0c1a77f1fc1@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev> <482926.patch.e0c1a77f1fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926#discussion_r2745137038
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpiodevice/default.nix b/pkgs/development/python-modules/gpiodevice/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  python,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  hatchling,
> +  hatch-fancy-pypi-readme,
> +  libgpiod,
> +}:
> +buildPythonPackage rec {

You should use `finalAttrs` pattern instead of `rec`. See: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370
Ex: https://github.com/NixOS/nixpkgs/pull/484512/changes
