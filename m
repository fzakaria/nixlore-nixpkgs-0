From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim-slides: 5.5.1 -> 5.5.2
Date: Sun, 07 Sep 2025 22:01:29 +0000
Message-ID: <440983.rc2328863301@nixpkgs.nixlore.dev>
In-Reply-To: <440983.rc2328749169@nixpkgs.nixlore.dev>
References: <440983@nixpkgs.nixlore.dev> <440983.rc2328749169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440983#discussion_r2328863301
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

Oh it already has qtmultimedia yet alone that's insufficient. :/ I'll see if I can figure it out.
