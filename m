From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sun, 28 Sep 2025 01:49:15 +0000
Message-ID: <433247.rc2384426559@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2384426559
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,287 @@
> [...]
> +      NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
> +    };
> +
> +    cmakeFlags = [ (lib.cmakeFeature "Python_ROOT_DIR" "${pythonBuildEnv}") ];
> +
> +    separateDebugInfo = true;
> +    # vtk uses qtbase so we're forced to specify wrapping behavior
> +    dontWrapQtApps = true;

```suggestion
```
