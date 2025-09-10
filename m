From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapp-thumbnailers: init at 1.2.8
Date: Wed, 10 Sep 2025 07:48:48 +0000
Message-ID: <428135.rc2335878472@nixpkgs.nixlore.dev>
In-Reply-To: <428135.rc2334314403@nixpkgs.nixlore.dev>
References: <428135@nixpkgs.nixlore.dev> <428135.rc2334314403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428135#discussion_r2335878472
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  xapp,
> +
> +  dcraw,
> +  gimp,
> +  libjxl,
> +  squashfsTools,
> +
> +  # Exclude "raw" for now because dcraw is vulnerable.

> We should just inherit `xapp.meta.platforms` then.

> Just have `enabledThumbnailers` as an argument, that will contain a list of what to enable.

Alright, done!
