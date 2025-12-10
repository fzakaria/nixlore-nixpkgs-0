From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Justfile: Initialise Justfile with common commands
Date: Wed, 10 Dec 2025 16:35:12 +0000
Message-ID: <467740.rc2607389650@nixpkgs.nixlore.dev>
In-Reply-To: <467740.rc2607372828@nixpkgs.nixlore.dev>
References: <467740@nixpkgs.nixlore.dev> <467740.rc2607372828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467740#discussion_r2607389650
X-GitHub-Login: Dietr1ch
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

Same, my concern is discovery. Don't make contributors read the fragmented docs between the repo, the multiple wikis, and whatnot to find useful commands they might run.

Is it longer? On my shell I'd do `just pul-> $PR` because just gets its recipes autocompleted on decent shells.
