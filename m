From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] love: modernize build system and fix darwin runtime issues
Date: Sun, 05 Oct 2025 20:01:46 +0000
Message-ID: <446288.rc2404642682@nixpkgs.nixlore.dev>
In-Reply-To: <446288.rc2386777171@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev> <446288.rc2386777171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288#discussion_r2404642682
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

I put them in alphabetical order now. This PR is all dirty, I'll make a new PR in a min and tag u 🏷️
