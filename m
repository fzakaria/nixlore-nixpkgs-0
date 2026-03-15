From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Sun, 15 Mar 2026 15:07:24 +0000
Message-ID: <494568.rc2936871262@nixpkgs.nixlore.dev>
In-Reply-To: <494568.patch.c6883a41bc82@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev> <494568.patch.c6883a41bc82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#discussion_r2936871262
X-GitHub-Login: Prince213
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

So the package only provides this one file?
