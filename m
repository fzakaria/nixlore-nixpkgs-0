From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deadalus: init at 3.0.5
Date: Thu, 10 Dec 2026 15:41:04 +0000
Message-ID: <600199.rc4874965175@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.8fbcc1f02064@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.8fbcc1f02064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4874965175
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210154104.WyRcV1icarYB4xKYXskdbIX8rLVh0Cv0kDfd-pVN4X8@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    OMP_NUM_THREADS = 1;
> +    NUMEXPR_MAX_THREADS = 1;
> +  };
> +
> +  buildInputs = [
> +    openmpi
> +    fftw'
> +  ];

add everything inside the `buildInputs` to the `dependencies`. At source, they're the same and dependencies is part of the pythonModules naming
