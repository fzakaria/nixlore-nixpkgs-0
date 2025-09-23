From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.locust: fix locust and locust.webui builds
Date: Tue, 23 Sep 2025 11:52:35 +0000
Message-ID: <441374.rc2372053837@nixpkgs.nixlore.dev>
In-Reply-To: <441374.rc2371602902@nixpkgs.nixlore.dev>
References: <441374@nixpkgs.nixlore.dev> <441374.rc2371602902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441374#discussion_r2372053837
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locust/webui.nix b/pkgs/development/python-modules/locust/webui.nix
> @@ -1,30 +1,35 @@
> [...]
> +    yarn-berry
> +    yarn-berry.yarnBerryConfigHook
>      nodejs
>    ];
>  
> +  buildPhase = ''
> +    yarn build
> +  '';

Implemented.
