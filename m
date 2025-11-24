From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kreya: init at 1.18.0
Date: Mon, 24 Nov 2025 17:55:02 +0000
Message-ID: <462064.rc2557218891@nixpkgs.nixlore.dev>
In-Reply-To: <462064.rc2556770837@nixpkgs.nixlore.dev>
References: <462064@nixpkgs.nixlore.dev> <462064.rc2556770837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462064#discussion_r2557218891
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    mkdir -p $out/share/kreya/
> +    cp -r example-project $out/share/kreya/
> +    cp -r protoc $out/share/kreya/
> +    cp kreya.xml $out/share/kreya/
> +
> +    makeWrapper $out/lib/kreya $out/bin/kreya \
> +      --set LD_LIBRARY_PATH "$out/lib:${lib.makeLibraryPath libraries}"

And icu, ssl.
