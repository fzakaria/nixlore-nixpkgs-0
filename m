From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild: remove
Date: Tue, 02 Dec 2025 16:39:23 +0000
Message-ID: <466809.rc2582000994@nixpkgs.nixlore.dev>
In-Reply-To: <466809.patch.19b7452eff85@nixpkgs.nixlore.dev>
References: <466809@nixpkgs.nixlore.dev> <466809.patch.19b7452eff85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466809#discussion_r2582000994
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1165,6 +1165,7 @@ mapAliases {
>      else
>        nixfmt;
>    nixForLinking = throw "nixForLinking has been removed, use `nixVersions.nixComponents_<version>` instead"; # Added 2025-08-14
> +  nixos-rebuild = nixos-rebuild-ng;

Let's do the reverse: move `nixos-rebuild-ng` to `nixos-rebuild`, and add `warnAlias` to the `-ng` variant. And add the timestamp.
