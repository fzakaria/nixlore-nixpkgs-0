From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycolmap: init at unstable-3.12.5-openimageio
Date: Sun, 12 Oct 2025 03:02:34 +0000
Message-ID: <450758.rc2423304154@nixpkgs.nixlore.dev>
In-Reply-To: <450758.patch.39f96ce76f2a@nixpkgs.nixlore.dev>
References: <450758@nixpkgs.nixlore.dev> <450758.patch.39f96ce76f2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450758#discussion_r2423304154
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycolmap/default.nix b/pkgs/development/python-modules/pycolmap/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  buildInputs = [ colmap ] ++ colmap.depsAlsoForPycolmap;
> +
> +  dependencies = [ numpy ];
> +
> +  pythonImportsCheck = "pycolmap";
> +
> +  meta = with lib; {

please remove `with lib;`, using `with xxx;` is not recommended in a large scope
