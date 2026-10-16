From: "mrjbq7" <mrjbq7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 15:26:19 +0000
Message-ID: <573955.rc4296310692@nixpkgs.nixlore.dev>
In-Reply-To: <573955.rc4278633480@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev> <573955.rc4278633480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#discussion_r4296310692
X-GitHub-Login: mrjbq7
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

GTK3 works on 64-bit also if having GTK4 and GTK3 both available was desirable.
