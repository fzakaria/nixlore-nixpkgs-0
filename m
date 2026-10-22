From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sameboy: 1.0.2 -> 1.0.5, modernize, add darwin support
Date: Thu, 22 Oct 2026 02:05:01 +0000
Message-ID: <577087.rc4343856604@nixpkgs.nixlore.dev>
In-Reply-To: <577087.rc4343502319@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev> <577087.rc4343502319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087#discussion_r4343856604
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sameboy/package.nix b/pkgs/by-name/sa/sameboy/package.nix
> @@ -2,62 +2,106 @@
> [...]
> +    gdk-pixbuf
> +    glib
>    ];
> -  buildInputs = [ SDL2 ];
>  
>    makeFlags = [
>      "CONF=release"
> +    # Also sets DATA_DIR, where the SDL frontend looks for its resources.

Gotcha. I'll make it clearer.
