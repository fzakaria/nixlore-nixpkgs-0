From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_shrinkray:_25.9.1-unstable-2025-09-11_=E2=86=92?= =?utf-8?q?_26.1.1.0?=
Date: Fri, 06 Feb 2026 07:10:29 +0000
Message-ID: <483827.rc2772663771@nixpkgs.nixlore.dev>
In-Reply-To: <483827.rc2772332524@nixpkgs.nixlore.dev>
References: <483827@nixpkgs.nixlore.dev> <483827.rc2772332524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483827#discussion_r2772663771
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-plotext/default.nix b/pkgs/development/python-modules/textual-plotext/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "textual-plotext";
> +  version = "1.0.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

GitHub has no tag for the current PyPI version 1.0.1.

- https://github.com/Textualize/textual-plotext/issues/18
