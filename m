From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Mon, 08 Sep 2025 17:26:28 +0000
Message-ID: <427615.rc2330884805@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2330187685@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2330187685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2330884805
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    ## the differences to the original build process.
> +    ## LANG=C is required so that the index file is properly sorted.
> +    sed -Ef "${sed-scripts.fixes}" ../gcide-${version}/CIDE.?  |
> +      sed -f debian/sedfile |
> +      ./webfilter |
> +      sed -Ef "${sed-scripts.post_webfilter}" |
> +      tee pre_webfmt.data |
> +      LANG=C ./webfmt -c;

MicroSoft© TypeScript™ and/or Oracle© JavaScript®, but still makes me feel safer to be explicit x-)

...  I'll remove 'em though as Bash is mostly sane about using line-endings...  _mostly_
