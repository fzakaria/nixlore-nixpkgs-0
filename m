From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Some CMake v4 fixes
Date: Sat, 20 Sep 2025 15:43:07 +0000
Message-ID: <444660.rc2365688517@nixpkgs.nixlore.dev>
In-Reply-To: <444660.patch.25414e6a317c@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev> <444660.patch.25414e6a317c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660#discussion_r2365688517
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qdldl/default.nix b/pkgs/development/python-modules/qdldl/default.nix
> @@ -1,25 +1,56 @@
> [...]
> +    owner = "osqp";
> +    repo = "qdldl-python";
> +    tag = "v${version}";
> +    hash = "sha256-XHdvYWORHDYy/EIqmlmFQZwv+vK3I+rPIrvcEW1JyIw=";
>    };
>  
> +  # use up-to-date qdldl for CMake v4
> +  postPatch = ''

This would probably be nicer as an actual `.patch`.
