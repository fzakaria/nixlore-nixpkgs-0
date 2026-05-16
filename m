From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: 8.0.3 -> 9.1.7
Date: Sat, 16 May 2026 14:02:15 +0000
Message-ID: <494397.rc3252901845@nixpkgs.nixlore.dev>
In-Reply-To: <494397.rc3252897133@nixpkgs.nixlore.dev>
References: <494397@nixpkgs.nixlore.dev> <494397.rc3252897133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494397#discussion_r3252901845
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/husky/package.nix b/pkgs/by-name/hu/husky/package.nix
> @@ -2,27 +2,52 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/node_modules/husky
> +    cp {index,bin}.js $out/lib/node_modules/husky
> +    cp husky $out/lib/node_modules/husky
> +
> +    mkdir -p $out/bin
> +    ln -s $out/lib/node_modules/husky/bin.js $out/bin/husky

I forget to use install each time 😅
