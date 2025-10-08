From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Wed, 08 Oct 2025 12:42:24 +0000
Message-ID: <444603.rc2413730758@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.df7054275532@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.df7054275532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2413730758
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/README.md b/pkgs/applications/networking/instant-messengers/linphone/README.md
> @@ -0,0 +1,42 @@
> [...]
> +
> +## Updating
> +
> +Updating is done in 3 steps:
> +
> +1. Update the main Linphone application in the derivation directly
> +2. Update all libraries derived from the `linphone-sdk` monorepo, by updating the monorepo version and hash in
> +   `./default.nix`

Nit: [one line per sentence](github.com/NixOS/nixpkgs/pull/421062). This is the only example I spotted: the rest is ✅
