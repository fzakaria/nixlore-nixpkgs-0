From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browser-sync: init at 3.0.3
Date: Sun, 01 Mar 2026 09:34:37 +0000
Message-ID: <487195.rc2868712874@nixpkgs.nixlore.dev>
In-Reply-To: <487195.rc2868684605@nixpkgs.nixlore.dev>
References: <487195@nixpkgs.nixlore.dev> <487195.rc2868684605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487195#discussion_r2868712874
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browser-sync/package.nix b/pkgs/by-name/br/browser-sync/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  sourceRoot = "source/packages/browser-sync";
> +
> +  nodejs = nodejs_22;
> +
> +  npmDepsHash = "sha256-HvV7zaD8EZiXR7S7fZRT3zDpUxa3B9Gza9fl8zEurLA=";
> +
> +  meta = {
> +    description = "Keep multiple browsers & devices in sync when building websites.";

Done.
