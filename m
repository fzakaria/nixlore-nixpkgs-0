From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlstarlet: 1.6.1 -> 1.7.0
Date: Fri, 18 Sep 2026 13:12:42 +0000
Message-ID: <564063.rc4047025091@nixpkgs.nixlore.dev>
In-Reply-To: <564063.patch.a940c632a579@nixpkgs.nixlore.dev>
References: <564063@nixpkgs.nixlore.dev> <564063.patch.a940c632a579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564063#discussion_r4047025091
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmlstarlet/package.nix b/pkgs/by-name/xm/xmlstarlet/package.nix
> @@ -1,44 +1,34 @@
> [...]
> -    })
> -    (fetchurl {
> -      name = "libxml-2.14.patch";
> -      url = "https://github.com/termux/termux-packages/raw/39135f3f1190268d127b998c2c6040d9af611ba5/packages/xmlstarlet/libxml2-2.14-attribute-unused.patch";
> -      hash = "sha256-zHkUQsrhPLWI3kdfCITbcixpBmDRmxSM2Viz5R+8q5E=";
> -    })
> -  ];
> +  configureFlags = [ "--disable-install-docs" ];

Please add a comment describing why
