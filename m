From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aks-mcp-server: fix darwin tests
Date: Mon, 31 Aug 2026 08:23:12 +0000
Message-ID: <552659.rc3892815013@nixpkgs.nixlore.dev>
In-Reply-To: <552659.rc3890716814@nixpkgs.nixlore.dev>
References: <552659@nixpkgs.nixlore.dev> <552659.rc3890716814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552659#discussion_r3892815013
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -49,6 +49,10 @@ buildGoModule (finalAttrs: {
>      "-skip=TestClient"
>    ];
>  
> +  preCheck = ''

Thanks for the review. Fixed with [bf12338](https://github.com/NixOS/nixpkgs/pull/552659/commits/bf1233883a9780641cb3530665f590f279e97419).
