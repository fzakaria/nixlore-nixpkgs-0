From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.grimp: init at 3.12; import-linter: init at 2.5.2; maintainers: add sloschert
Date: Sun, 26 Oct 2025 20:15:59 +0000
Message-ID: <455958.rc2464093123@nixpkgs.nixlore.dev>
In-Reply-To: <455958.patch.b698c0a64f38@nixpkgs.nixlore.dev>
References: <455958@nixpkgs.nixlore.dev> <455958.patch.b698c0a64f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455958#discussion_r2464093123
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grimp/default.nix b/pkgs/development/python-modules/grimp/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "grimp";
> +  version = "3.12";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-GnM7HXGcQr0vraWCQJdfp9CZNrVxIMNLZM+zHkJwEBA=";

same
```suggestion
    hash = "sha256-GnM7HXGcQr0vraWCQJdfp9CZNrVxIMNLZM+zHkJwEBA=";
```
