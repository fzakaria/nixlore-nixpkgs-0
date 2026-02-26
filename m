From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Thu, 26 Feb 2026 13:32:20 +0000
Message-ID: <490985.rc2859060886@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.716e8be9571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2859060886
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/traefik.nix b/nixos/tests/traefik.nix
> @@ -53,21 +56,16 @@
> [...]
> +          static.settings = {
>              global = {
>                checkNewVersion = false;
>                sendAnonymousUsage = false;
>              };
>  
> -            entryPoints.web.address = ":\${HTTP_PORT}";
> +            entryPoints.web.address = ":\80";

Why this change? It might be nice to test environment files.
