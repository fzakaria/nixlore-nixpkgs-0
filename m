From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Tue, 03 Mar 2026 16:17:59 +0000
Message-ID: <490985.rc2879217998@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859137880@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859137880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2879217998
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,540 @@
> [...]
>        '';
>      };
>  
> -    group = mkOption {
> +    user = mkOption {
>        default = "traefik";
> -      type = types.str;
>        example = "docker";

i'm struggling to think of a different user that traefik would realistically run under...
