From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Thu, 06 Nov 2025 22:28:43 +0000
Message-ID: <455502.rc2501061548@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2500464360@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2500464360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2501061548
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -441,6 +441,7 @@ mapAliases {
>    copilot-language-server-fhs = lib.warnOnInstantiate "The package set `copilot-language-server-fhs` has been renamed to `copilot-language-server`." copilot-language-server; # Added 2025-09-07
>    copper = throw "'copper' has been removed, as it was broken since 22.11"; # Added 2025-08-22
>    cordless = throw "'cordless' has been removed due to being archived upstream. Consider using 'discordo' instead."; # Added 2025-06-07
> +  corepack_latest = throw "'corepack_latest' has been removed, use 'corepack.overrideAttrs { nodejs = pkgs.nodejs_latest; }' instead"; # Added 2025-10-25

https://github.com/nodejs/node/commit/004ecc12eb43c1253274728209c0790f06820437 / https://github.com/nodejs/node/commit/f31c88021b5b815bf776066c8eca510696b8c744
