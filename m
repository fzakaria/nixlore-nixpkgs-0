From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: move to by-name and refactor
Date: Tue, 16 Dec 2025 03:12:46 +0000
Message-ID: <470920.rc2621596227@nixpkgs.nixlore.dev>
In-Reply-To: <470920.rc2617930505@nixpkgs.nixlore.dev>
References: <470920@nixpkgs.nixlore.dev> <470920.rc2617930505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470920#discussion_r2621596227
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    if optimizationSupport != null then
> +      lib.warn ''`optimizationSupport` is deprecated in guitarix; use `enableOptimization` instead.'' optimizationSupport
> +    else
> +      false,
> +  enableNSM ? true, # Enables NSM support
> +  optimizationSupport ? null,
> +  withAvahi ? true,
> +  withBluez ? stdenv.hostPlatform.isLinux,

https://github.com/NixOS/nixpkgs/pull/470920#discussion_r2621595389
