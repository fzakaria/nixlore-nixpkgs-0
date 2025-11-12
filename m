From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Wed, 12 Nov 2025 18:57:20 +0000
Message-ID: <429821.rc2519444379@nixpkgs.nixlore.dev>
In-Reply-To: <429821.rc2513946768@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev> <429821.rc2513946768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#discussion_r2519444379
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Dao-AILab";
> +    repo = "flash-attention";
> +    tag = "v${version}";
> +    hash = "sha256-RrayQOxQzGJMQK5jmMziR59p8CTF8mpEyJsqzouEW1s=";
> +  };
> +  postPatch = ''
> +    rmdir csrc/cutlass

It seems to work. Not sure what the original reason was.
