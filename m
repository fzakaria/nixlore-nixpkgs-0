From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sat, 16 Aug 2025 01:14:08 +0000
Message-ID: <433247.rc2280081846@nixpkgs.nixlore.dev>
In-Reply-To: <433247.rc2278404262@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.rc2278404262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2280081846
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,228 @@
> [...]
> +    pythonSupport = true;
> +    mpiSupport = false;
> +  };
> +
> +  occt = opencascade-occtWithVtk.override {
> +    vtk = vtk';
> +  };
> +

No worries, this makes it simpler for me!
