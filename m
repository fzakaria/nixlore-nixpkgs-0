From: "TheConcierge" <TheConcierge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.inky: init at 2.3.0
Date: Fri, 30 Jan 2026 21:06:19 +0000
Message-ID: <482926.rc2747984201@nixpkgs.nixlore.dev>
In-Reply-To: <482926.rc2745116367@nixpkgs.nixlore.dev>
References: <482926@nixpkgs.nixlore.dev> <482926.rc2745116367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482926#discussion_r2747984201
X-GitHub-Login: TheConcierge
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

yep, good catch!
