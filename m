From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nix: Support local-only store
Date: Tue, 28 Jul 2026 04:01:16 +0000
Message-ID: <536721.rc3662668984@nixpkgs.nixlore.dev>
In-Reply-To: <536721.patch.80958945e2c2@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev> <536721.patch.80958945e2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721#discussion_r3662668984
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
> @@ -114,17 +103,6 @@ in
> [...]
> -    );
> -
> -    users.users = nixbldUsers;
> -
> -    services.displayManager.hiddenUsers = lib.attrNames nixbldUsers;
> -
>      # Legacy configuration conversion.
>      nix.settings.sandbox-fallback = false;

We lost this in daemon-less mode.
