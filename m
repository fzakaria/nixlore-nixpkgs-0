From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kopf: fix build
Date: Tue, 24 Mar 2026 22:37:54 +0000
Message-ID: <502893.rc2984715330@nixpkgs.nixlore.dev>
In-Reply-To: <502893.patch.a080be2142fb@nixpkgs.nixlore.dev>
References: <502893@nixpkgs.nixlore.dev> <502893.patch.a080be2142fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502893#discussion_r2984715330
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kmock/default.nix b/pkgs/development/python-modules/kmock/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    aiohttp
> +    attrs
> +    jsonpatch
> +    yarl
> +  ];

Missing typing_extensions
