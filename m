From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Thu, 15 Oct 2026 08:48:16 +0000
Message-ID: <573955.rc4280927093@nixpkgs.nixlore.dev>
In-Reply-To: <573955.rc4278633480@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev> <573955.rc4278633480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#discussion_r4280927093
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
> @@ -13,18 +13,20 @@
> [...]
>    glib,
> -  gtk2-x11,
> -  gtkglext,
> +  gtk2-x11, # to be retired with <= 0.101
> +  gtkglext, # to be retired with <= 0.101
>    libGL,
>    libGLU,
> +  gtk4,

Nixpkgs does not support i686-linux on first tier anymore. So, I wouldn't consider it.
