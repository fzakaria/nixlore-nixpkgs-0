From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.0.17 -> 2.0.22
Date: Sat, 18 Oct 2025 11:51:49 +0000
Message-ID: <453170.rc2442298299@nixpkgs.nixlore.dev>
In-Reply-To: <453170.patch.4419dc0a76f4@nixpkgs.nixlore.dev>
References: <453170@nixpkgs.nixlore.dev> <453170.patch.4419dc0a76f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453170#discussion_r2442298299
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/update.sh b/pkgs/by-name/cl/claude-code/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell --pure -i bash --packages nodejs nix-update git
> +#!nix-shell --pure --keep NIX_PATH -i bash --packages nodejs nix-update git

Why we need keep NIX_PATH env? Is nix-update use it?
