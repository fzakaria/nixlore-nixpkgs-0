From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Mon, 16 Mar 2026 05:51:25 +0000
Message-ID: <494568.rc2938301751@nixpkgs.nixlore.dev>
In-Reply-To: <494568.rc2936871262@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev> <494568.rc2936871262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#discussion_r2938301751
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hat-trie/package.nix b/pkgs/by-name/ha/hat-trie/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/include
> +    cp -r include/tsl $out/include/

`include/tsl` is a dir, not single file
