From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kawa: init at 3.1.1
Date: Mon, 11 Aug 2025 05:23:37 +0000
Message-ID: <429133.rc2265720575@nixpkgs.nixlore.dev>
In-Reply-To: <429133.rc2258016910@nixpkgs.nixlore.dev>
References: <429133@nixpkgs.nixlore.dev> <429133.rc2258016910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429133#discussion_r2265720575
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kawa/package.nix b/pkgs/by-name/ka/kawa/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    # Install info files
> +    mkdir -p $out/share/info
> +    cp doc/*.info* $out/share/info/
> +
> +    # Install man pages
> +    mkdir -p $out/share/man/man1
> +    cp doc/kawa.man $out/share/man/man1/kawa.1
> +    cp doc/qexo.man $out/share/man/man1/qexo.1

When I use `installManPage` I can't seem to do `man kawa`
