From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] love: modernize build system and fix darwin runtime issues
Date: Mon, 29 Sep 2025 09:05:53 +0000
Message-ID: <446288.rc2387225884@nixpkgs.nixlore.dev>
In-Reply-To: <446288.rc2386777171@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev> <446288.rc2386777171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288#discussion_r2387225884
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
> @@ -2,24 +2,23 @@
> [...]
> -  which,
> -  autoconf,
> -  automake,
> -  libtool,
> +  libmodplug,
> +  mpg123,
> +  lua5_1,
> +  mesa,

I was removing and adding libs (but in the wrong order) - I fix 🔨 I want to put them in alphabetical order, but I'll put them back close to the original.
