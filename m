From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sat, 16 Aug 2025 21:27:58 +0000
Message-ID: <433247.rc2280609185@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2280560081@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2280560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2280609185
X-GitHub-Login: tnytown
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

I'll change the commit message! They say they will begin tagging their releases sometime in the future: https://github.com/3MFConsortium/lib3mf_python/issues/4
