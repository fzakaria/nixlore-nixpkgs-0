From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-conduit: default database backend to rocksdb on 27.05 or later
Date: Mon, 07 Sep 2026 07:14:48 +0000
Message-ID: <475068.rc3947366274@nixpkgs.nixlore.dev>
In-Reply-To: <475068@nixpkgs.nixlore.dev>
References: <475068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475068#discussion_r3947366274
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -307,6 +307,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> 
>  - `services.esphome` no longer uses `DynamicUser`. The service now runs as a static `esphome` system user. systemd handles the migration from `/var/lib/private/esphome` automatically, but users with [impermanence](https://github.com/nix-community/impermanence) setups should ensure `/var/lib/esphome` is persisted.
> 
> +- `matrix-conduit` now uses rocksdb as the default database backend when `system.stateVersion` is set to `"26.05"` or later. A manual migration is necessary if you used sqlite as the backend before.

Could you roll the release notes and the state version guard over to 26.11 and ping me again?
