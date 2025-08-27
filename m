From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] x{gamma,gc,host,kbutils,kill}: update (some), refactor & move to pkgs/by-name from xorg namespace
Date: Wed, 27 Aug 2025 16:16:40 +0000
Message-ID: <436034.rc2304540453@nixpkgs.nixlore.dev>
In-Reply-To: <436034.patch.0304a6d2ecc6@nixpkgs.nixlore.dev>
References: <436034@nixpkgs.nixlore.dev> <436034.patch.0304a6d2ecc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436034#discussion_r2304540453
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xg/xgc/package.nix b/pkgs/by-name/xg/xgc/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libxaw
> +    libxt
> +  ];
> +
> +  installFlags = [ "appdefaultdir=$(out)/share/X11/app-defaults" ];

Why was this added?
