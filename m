From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kreya: init at 1.18.0
Date: Sun, 23 Nov 2025 15:56:02 +0000
Message-ID: <462064.rc2554170484@nixpkgs.nixlore.dev>
In-Reply-To: <462064.rc2553729733@nixpkgs.nixlore.dev>
References: <462064@nixpkgs.nixlore.dev> <462064.rc2553729733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462064#discussion_r2554170484
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    install -Dm755 *.so -t $out/lib
> +
> +    cp -r example-project $out/lib
> +    cp -r protoc $out/lib
> +    cp kreya.xml $out/lib
> +
> +    makeWrapper $out/lib/kreya $out/bin/kreya \
> +      --set LD_LIBRARY_PATH "$out/lib:${libraryPath}"

Done
