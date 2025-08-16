From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sat, 16 Aug 2025 19:22:38 +0000
Message-ID: <433247.rc2280560081@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.e639fdfb9b45@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.e639fdfb9b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2280560081
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lib3mf/default.nix b/pkgs/development/python-modules/lib3mf/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "lib3mf";
> +  inherit version;
> +  src = fetchFromGitHub {
> +    owner = "3MFConsortium";
> +    repo = "lib3mf_python";
> +    rev = "f460ae8588fa2ccc4afd247d5a57778536e47ec3";
> +    hash = "sha256-dVFbHin8rGxCWhrcTvL+YqfU/k/9Pu773nlC1l7wPHQ=";
> +  };

Can we urge upstream to use tag or integrate python binding in CMakeList.txt. The main interface LIB3MF.py only changes version string.
BTW, the commit message should be python3Packages.lib3mf: init at 2.4.1
