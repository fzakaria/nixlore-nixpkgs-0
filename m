From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Fri, 05 Sep 2025 01:26:25 +0000
Message-ID: <433247.rc2323895283@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.e639fdfb9b45@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.e639fdfb9b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2323895283
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lib3mf/default.nix b/pkgs/development/python-modules/lib3mf/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "3MFConsortium";
> +    repo = "lib3mf_python";
> +    rev = "f460ae8588fa2ccc4afd247d5a57778536e47ec3"; # untagged 2.4.1
> +    hash = "sha256-dVFbHin8rGxCWhrcTvL+YqfU/k/9Pu773nlC1l7wPHQ=";
> +  };
> +
> +  pyproject = true;

Same as trianglesolver, put `pyproject = true;` right behind pname,version as most python-module do. (and also make a blank line before src)
