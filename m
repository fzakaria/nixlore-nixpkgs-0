From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metbrewer: init at 0-unstable-2025-01-03
Date: Tue, 28 Jul 2026 09:17:20 +0000
Message-ID: <536963.rc3664290931@nixpkgs.nixlore.dev>
In-Reply-To: <536963.patch.19f506216e3d@nixpkgs.nixlore.dev>
References: <536963@nixpkgs.nixlore.dev> <536963.patch.19f506216e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536963#discussion_r3664290931
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metbrewer/default.nix b/pkgs/development/python-modules/metbrewer/default.nix

I think format is deprecated and should be replaced with
```suggestion
  pyproject = true;
```
see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters

> Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py.
