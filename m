From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] easytier: 2.6.4 -> 2.7.0
Date: Thu, 22 Oct 2026 16:25:42 +0000
Message-ID: <575504.rc4350848616@nixpkgs.nixlore.dev>
In-Reply-To: <575504.rc4335580206@nixpkgs.nixlore.dev>
References: <575504@nixpkgs.nixlore.dev> <575504.rc4335580206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575504#discussion_r4350848616
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/easytier.nix b/nixos/modules/services/networking/easytier.nix
> @@ -134,7 +134,10 @@ let
>              except `hostname` will be ignored. Valid formats are:
> 
>              - full uri for custom server: `udp://example.com:22020/<token>`
> -            - username only for official server: `<token>`
> +
> +            A full URL is mandatory: the bare-token (`<token>`) shorthand that
> +            earlier EasyTier versions accepted for the official server was
> +            removed in EasyTier 2.7.0.

Added a 26.11 release note covering all three changes: the full URL requirement for `configServer`, the WireGuard portal migration, and unknown `[flags]` keys now being fatal (linked to upstream #2670).
