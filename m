From: "bpeetz" <bpeetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim-slides: 5.5.1 -> 5.5.2
Date: Sun, 07 Sep 2025 16:13:00 +0000
Message-ID: <440983.rc2328749169@nixpkgs.nixlore.dev>
In-Reply-To: <440983.patch.294670e531f4@nixpkgs.nixlore.dev>
References: <440983@nixpkgs.nixlore.dev> <440983.patch.294670e531f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440983#discussion_r2328749169
X-GitHub-Login: bpeetz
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

This cannot be the actual way to fix `manim-slides` usage in combination with `pyqt6`. 

Is there another way to get `pyqt6` to include `PyQt6.QtMultimediaWidgets`?
CC: @LunNova (as the maintainer of `pyqt6`)
