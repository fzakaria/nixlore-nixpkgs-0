From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Justfile: Initialise Justfile with common commands
Date: Wed, 10 Dec 2025 16:30:42 +0000
Message-ID: <467740.rc2607372828@nixpkgs.nixlore.dev>
In-Reply-To: <467740.patch.5f74000a1497@nixpkgs.nixlore.dev>
References: <467740@nixpkgs.nixlore.dev> <467740.patch.5f74000a1497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467740#discussion_r2607372828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/Justfile b/Justfile
> @@ -0,0 +1,42 @@
> [...]
> +	nix-shell maintainers/scripts/update.nix \
> +	  --argstr commit true \
> +	  --argstr skip-prompt true \
> +	  --argstr package {{PACKAGE}}
> +
> +# Review a nixpkgs Pull Request
> +pull_request_review PR:
> +	nixpkgs-review pr {{PR}}

This is also just a longer alias of the original command.
