From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: change mod_muc default to upstream
Date: Sat, 21 Nov 2026 19:22:28 +0000
Message-ID: <591294.rc4654561353@nixpkgs.nixlore.dev>
In-Reply-To: <591294.patch.67dce4b0e5bf@nixpkgs.nixlore.dev>
References: <591294@nixpkgs.nixlore.dev> <591294.patch.67dce4b0e5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591294#discussion_r4654561353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -389,7 +389,7 @@ let
>        # See https://prosody.im/doc/modules/mod_muc for more details.
>        roomDefaultPublic = mkOption {
>          type = types.bool;
> -        default = true;
> +        default = false;

This needs a changelog entry, otherwise fine for me.
