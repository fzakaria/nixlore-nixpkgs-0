From: "wrrrzr" <wrrrzr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/readline: init
Date: Tue, 23 Sep 2025 20:21:22 +0000
Message-ID: <441801.rc2373362360@nixpkgs.nixlore.dev>
In-Reply-To: <441801.rc2373353010@nixpkgs.nixlore.dev>
References: <441801@nixpkgs.nixlore.dev> <441801.rc2373353010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441801#discussion_r2373362360
X-GitHub-Login: wrrrzr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/readline.nix b/nixos/modules/programs/readline.nix
> @@ -0,0 +1,136 @@
> [...]
> +    set meta-flag on
> +    set input-meta on
> +    set convert-meta off
> +    set output-meta on
> +    set colored-stats on
> +
> +    #set mark-symlinked-directories on
> +

Ok, fixed
