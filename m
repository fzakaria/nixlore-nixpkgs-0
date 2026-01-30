From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.inky: init at 2.3.0
Date: Fri, 30 Jan 2026 08:08:57 +0000
Message-ID: <482926.rc2745116367@nixpkgs.nixlore.dev>
In-Reply-To: <482926.patch.e0c1a77f1fc1@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev> <482926.patch.e0c1a77f1fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926#discussion_r2745116367
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpiodevice/default.nix b/pkgs/development/python-modules/gpiodevice/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  build-system = [
> +    hatchling
> +  ];
> +
> +  dependencies = [
> +    libgpiod
> +    hatch-fancy-pypi-readme

Shouldn't `hatch-fancy-pypi-readme` be added to `build-system` or `nativeBuildInputs `? See: https://github.com/pimoroni/gpiodevice-python/blob/main/pyproject.toml
