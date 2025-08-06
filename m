From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kawa: init at 3.1.1
Date: Wed, 06 Aug 2025 18:57:50 +0000
Message-ID: <429133.rc2258017400@nixpkgs.nixlore.dev>
In-Reply-To: <429133.patch.defecd64a3ac@nixpkgs.nixlore.dev>
References: <429133@nixpkgs.nixlore.dev> <429133.patch.defecd64a3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429133#discussion_r2258017400
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kawa/package.nix b/pkgs/by-name/ka/kawa/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    # Install man pages
> +    mkdir -p $out/share/man/man1
> +    cp doc/kawa.man $out/share/man/man1/kawa.1
> +    cp doc/qexo.man $out/share/man/man1/qexo.1
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${jdk11}/bin/java $out/bin/kawa \

What is `kawa.home` for?
