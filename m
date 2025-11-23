From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kreya: init at 1.18.0
Date: Sun, 23 Nov 2025 16:05:15 +0000
Message-ID: <462064.rc2554175220@nixpkgs.nixlore.dev>
In-Reply-To: <462064.rc2553730167@nixpkgs.nixlore.dev>
References: <462064@nixpkgs.nixlore.dev> <462064.rc2553730167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462064#discussion_r2554175220
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    install -Dm755 kreya -t $out/lib
> +    install -Dm755 *.so -t $out/lib
> +
> +    cp -r example-project $out/lib
> +    cp -r protoc $out/lib
> +    cp kreya.xml $out/lib
> +
> +    makeWrapper $out/lib/kreya $out/bin/kreya \

Can you suggest example/reference of makeProgram usage?
Cannot grep this in nixpkgs.
