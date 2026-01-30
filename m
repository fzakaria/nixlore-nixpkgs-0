From: "TheConcierge" <TheConcierge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.inky: init at 2.3.0
Date: Fri, 30 Jan 2026 21:08:51 +0000
Message-ID: <482926.rc2747990609@nixpkgs.nixlore.dev>
In-Reply-To: <482926.rc2745137038@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev> <482926.rc2745137038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926#discussion_r2747990609
X-GitHub-Login: TheConcierge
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

huh, interesting. can do, thank you for providing an example!
