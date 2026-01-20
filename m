From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Tue, 20 Jan 2026 04:36:55 +0000
Message-ID: <481815.rc2706726290@nixpkgs.nixlore.dev>
In-Reply-To: <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2706726290
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
> @@ -5,9 +5,9 @@
>    ...
>  }:
>  let
> -  cfg = config.services.stalwart-mail;
> +  cfg = config.services.stalwart;

The PR title is misleading, this does significantly more than just a version bump. I'd suggest something like `stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart; stalwart: 0.14.1 -> 0.15.4`.
