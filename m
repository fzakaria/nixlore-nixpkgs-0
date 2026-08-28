From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yanic: 1.8.3 -> 1.9.0
Date: Fri, 28 Aug 2026 20:37:03 +0000
Message-ID: <556515.rc3883878372@nixpkgs.nixlore.dev>
In-Reply-To: <556515.rc3879655004@nixpkgs.nixlore.dev>
References: <556515@nixpkgs.nixlore.dev> <556515.rc3879655004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556515#discussion_r3883878372
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
> @@ -37,7 +40,7 @@ buildGoModule (finalAttrs: {
>    meta = {
>      description = "Tool to collect and aggregate respondd data";
>      homepage = "https://github.com/FreifunkBremen/yanic";
> -    changelog = "https://github.com/FreifunkBremen/yanic/releases/tag/${finalAttrs.src.rev}";
> +    changelog = "https://github.com/FreifunkBremen/yanic/releases/tag/${finalAttrs.src.tag}";

Oops, good catch.
