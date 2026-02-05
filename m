From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_opencascade-occt:_7.8.1=E2=86=92_7.9.3?=
Date: Thu, 05 Feb 2026 19:38:44 +0000
Message-ID: <486359.rc2770827168@nixpkgs.nixlore.dev>
In-Reply-To: <486359.patch.32c29900453c@nixpkgs.nixlore.dev>
References: <486359@nixpkgs.nixlore.dev> <486359.patch.32c29900453c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486359#discussion_r2770827168
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
> @@ -17,25 +17,45 @@
> [...]
> +      hash = "sha256-rok2CSIsihzKOlDo8bd6JKneZbLTnm8x1ZxlzAo0z8g=";
> +    };
> +  });
> +in
>  stdenv.mkDerivation rec {
>    pname = "pythonocc-core";
> -  version = "7.8.1.1";
> +  version = "7.9.0";

```suggestion
  version = "7.9.0-unstable-2025-12-31";
```
just use the latest commit in master branch which pin  opencascade-occt_7_9_3 and swig 4.4.1
See https://github.com/tpaviot/pythonocc-core/pull/1473
