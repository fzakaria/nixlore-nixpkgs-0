From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anndata: 0.12.7 -> 0.13.2
Date: Sun, 19 Jul 2026 06:14:50 +0000
Message-ID: <543253.rc3610016415@nixpkgs.nixlore.dev>
In-Reply-To: <543253.patch.6d821bb344df@nixpkgs.nixlore.dev>
References: <543253@nixpkgs.nixlore.dev> <543253.patch.6d821bb344df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543253#discussion_r3610016415
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
> @@ -1,52 +1,67 @@
> [...]
> +  scipy,
> +  scverse-misc,
> +  zarr,
> +  pythonOlder,
> +  typing-extensions,
> +
> +  # tests
> +

extra line
