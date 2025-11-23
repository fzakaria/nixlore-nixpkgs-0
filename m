From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kreya: init at 1.18.0
Date: Sun, 23 Nov 2025 03:23:02 +0000
Message-ID: <462064.rc2553729954@nixpkgs.nixlore.dev>
In-Reply-To: <462064.patch.75830833efea@nixpkgs.nixlore.dev>
References: <462064@nixpkgs.nixlore.dev> <462064.patch.75830833efea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462064#discussion_r2553729954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 kreya -t $out/lib
> +    install -Dm755 *.so -t $out/lib
> +
> +    cp -r example-project $out/lib
> +    cp -r protoc $out/lib
> +    cp kreya.xml $out/lib

Please do not pullote $out/lib with all those random things. The second block of files should go to $out/share/kreya/
