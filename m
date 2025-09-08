From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim-slides: 5.5.1 -> 5.5.2
Date: Mon, 08 Sep 2025 00:45:08 +0000
Message-ID: <440983.rc2328925144@nixpkgs.nixlore.dev>
In-Reply-To: <440983.rc2328749169@nixpkgs.nixlore.dev>
References: <440983@nixpkgs.nixlore.dev> <440983.rc2328749169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440983#discussion_r2328925144
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
> @@ -72,26 +79,49 @@ buildPythonPackage rec {
> [...]
> +      manim
> +    ];
> +    manimgl = [
> +      manimgl
> +      setuptools
> +    ];
> +    pyqt6 = [
> +      # TODO(@bpeetz): Using `pyside6` instead also works (and does not require a

#441080 will fix pyqt6 lacking QtMultimediaWidgets
