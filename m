From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Mon, 25 Aug 2025 18:51:29 +0000
Message-ID: <429821.rc2298858314@nixpkgs.nixlore.dev>
In-Reply-To: <429821.patch.54dcb2f35347@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev> <429821.patch.54dcb2f35347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#discussion_r2298858314
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Dao-AILab";
> +    repo = "flash-attention";
> +    tag = "v${version}";
> +    hash = "sha256-RrayQOxQzGJMQK5jmMziR59p8CTF8mpEyJsqzouEW1s=";
> +  };
> +
> +  postPatch = ''

IIRC you need to patch setup.py so it respects the given CUDA capabilities.
