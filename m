From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.ovito: init at 3.14.1
Date: Mon, 20 Oct 2025 19:00:48 +0000
Message-ID: <452864.rc2445856896@nixpkgs.nixlore.dev>
In-Reply-To: <452864.patch.e738a72f42e8@nixpkgs.nixlore.dev>
References: <452864@nixpkgs.nixlore.dev> <452864.patch.e738a72f42e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452864#discussion_r2445856896
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovito/default.nix b/pkgs/development/python-modules/ovito/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pyside6,
> +}:
> +
> +buildPythonPackage {
> +  pname = "ovito";
> +  version = "3.14.0";
> +  format = "wheel";
> +  pyproject = true;

only one of these must be present, and `pyproject=true` already covers most of the Python projects (except some Meson-based), even those with an old `setup.py` (once again, pay attention to every red check)
