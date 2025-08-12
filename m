From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kawa: init at 3.1.1
Date: Tue, 12 Aug 2025 02:48:09 +0000
Message-ID: <429133.rc2268441774@nixpkgs.nixlore.dev>
In-Reply-To: <429133.rc2258017400@nixpkgs.nixlore.dev>
References: <429133@nixpkgs.nixlore.dev> <429133.rc2258017400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429133#discussion_r2268441774
X-GitHub-Login: siraben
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

Not needed anymore it seems
