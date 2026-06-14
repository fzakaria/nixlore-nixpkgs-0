From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lark-oapi: init at 1.6.8
Date: Sun, 14 Jun 2026 10:10:38 +0000
Message-ID: <531542.rc3409368177@nixpkgs.nixlore.dev>
In-Reply-To: <531542.patch.154a3f4b142d@nixpkgs.nixlore.dev>
References: <531542@nixpkgs.nixlore.dev> <531542.patch.154a3f4b142d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531542#discussion_r3409368177
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "lark-oapi";
> +  version = "1.6.8";
> +  format = "wheel";
> +
> +  src = fetchPypi {

Git forge tarballs are preferred over Pypi ones (mostly because Pypi archives lack tests), Pypi ones can be resorted to if the repo doesn't provide tags (this one does)
