From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/writefreely: add support for email smtp password + minor fixes
Date: Tue, 07 Jul 2026 19:08:31 +0000
Message-ID: <458481.rc3539009426@nixpkgs.nixlore.dev>
In-Reply-To: <458481.rc3539003404@nixpkgs.nixlore.dev>
References: <458481@nixpkgs.nixlore.dev> <458481.rc3539003404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458481#discussion_r3539009426
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
> @@ -124,7 +134,7 @@ let
>            --silent \
>            --raw \
>            --skip-column-names \
> -          --execute "$1" \
> +          --execute "$1"

Nevermind, I thought this PR were still open and awaiting reviews.
