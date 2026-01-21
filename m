From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: add option to include database CLI tools in PATH
Date: Wed, 21 Jan 2026 19:37:09 +0000
Message-ID: <480768.rc2714056079@nixpkgs.nixlore.dev>
In-Reply-To: <480768.patch.6518c4de3b90@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev> <480768.patch.6518c4de3b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768#discussion_r2714056079
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kea/dhcp6-postgres.nix b/nixos/tests/kea/dhcp6-postgres.nix
> @@ -0,0 +1,201 @@
> [...]
> +
> +{
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +{
> +  meta.maintainers = with lib.maintainers; [ wfdewith ];

@mweinelt should I add you here as well?
