From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add mysql-config dependency
Date: Thu, 11 Jun 2026 02:57:39 +0000
Message-ID: <498421.rc3392978796@nixpkgs.nixlore.dev>
In-Reply-To: <498421.rc3370258214@nixpkgs.nixlore.dev>
References: <498421@nixpkgs.nixlore.dev> <498421.rc3370258214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498421#discussion_r3392978796
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
> @@ -54,7 +55,20 @@
> [...]
> +      "$PKG_CONFIG" --cflags mysqlclient
> +    elif [ "$1" == "--libs" ]; then
> +      "$PKG_CONFIG" --libs mysqlclient
> +    else
> +      echo "fake_mysql_config: unsupported option: $1" >&2
> +      exit 1
> +    fi
> +  '';

> Is it possible to patch libmysqlclient for fixing this?

I am not aware of a way to do this.
