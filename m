From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild: remove
Date: Tue, 02 Dec 2025 17:39:14 +0000
Message-ID: <466809.rc2582208400@nixpkgs.nixlore.dev>
In-Reply-To: <466809.rc2582000994@nixpkgs.nixlore.dev>
References: <466809@nixpkgs.nixlore.dev> <466809.rc2582000994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466809#discussion_r2582208400
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1165,6 +1165,7 @@ mapAliases {
>      else
>        nixfmt;
>    nixForLinking = throw "nixForLinking has been removed, use `nixVersions.nixComponents_<version>` instead"; # Added 2025-08-14
> +  nixos-rebuild = nixos-rebuild-ng;

I prefer to focus this PR only in the removal of `nixos-rebuild`. Moving `nixos-rebuild-ng` to be `nixos-rebuild` is my end goal, but this will need lots of changes and will make this PR bigger than necessary.  This is also why I don't want to add a `warnAlias`  right now.
