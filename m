From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Mon, 08 Sep 2025 17:23:24 +0000
Message-ID: <427615.rc2330878742@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2330185616@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2330185616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2330878742
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      s/${_major_debver}/${version}/ ;
> +    }" scan.l;
> +  '';
> +
> +  buildPhase = ''
> +    make;
> +
> +    ## Do the conversion explicitly, instead of `make db', to account for all

Trying it out now, and I'll include this change if things build (and execute) as expected :-)

**Edit** it vverks!...  thanks for the correction
