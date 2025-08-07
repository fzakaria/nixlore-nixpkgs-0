From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mozjpeg-lossless-optimization: rename from snake case, do some cleanup
Date: Thu, 07 Aug 2025 01:14:00 +0000
Message-ID: <426394.rc2258636735@nixpkgs.nixlore.dev>
In-Reply-To: <426394.patch.77079b1b5d92@nixpkgs.nixlore.dev>
References: <426394@nixpkgs.nixlore.dev> <426394.patch.77079b1b5d92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426394#discussion_r2258636735
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
> @@ -10,35 +9,40 @@
> [...]
> -  propagatedBuildInputs = [ cffi ];
> +  build-system = [
> +    cffi
> +    cmake
> +    setuptools
> +  ];
> +
> +  dependencies = [ cffi ];

having cffi has both build-system and dep is required?
