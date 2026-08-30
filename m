From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aks-mcp-server: fix darwin tests
Date: Sun, 30 Aug 2026 22:28:52 +0000
Message-ID: <552659.rc3890716814@nixpkgs.nixlore.dev>
In-Reply-To: <552659.patch.df4bd2f479a4@nixpkgs.nixlore.dev>
References: <552659@nixpkgs.nixlore.dev> <552659.patch.df4bd2f479a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552659#discussion_r3890716814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -49,6 +49,10 @@ buildGoModule (finalAttrs: {
>      "-skip=TestClient"
>    ];
>  
> +  preCheck = ''

Why not make this conditional on darwin?
