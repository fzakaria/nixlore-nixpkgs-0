From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: move to by-name
Date: Fri, 16 Oct 2026 23:49:28 +0000
Message-ID: <564916.rc4300327661@nixpkgs.nixlore.dev>
In-Reply-To: <564916.rc4053426199@nixpkgs.nixlore.dev>
References: <564916@nixpkgs.nixlore.dev> <564916.rc4053426199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564916#discussion_r4300327661
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astroid/package.nix b/pkgs/by-name/as/astroid/package.nix
> @@ -13,21 +13,26 @@
> [...]
>    gsettings-desktop-schemas,
>    gobject-introspection,
>    python3,
>    fetchpatch,
>  
> -  # vim to be used, should support the GUI mode.
> -  vim,
> +  vim-full,

could be a follow-up
