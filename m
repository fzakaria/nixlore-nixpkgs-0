From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: add clang, fix update script, add myself as maintainer
Date: Mon, 27 Jul 2026 22:25:45 +0000
Message-ID: <546168.rc3661338275@nixpkgs.nixlore.dev>
In-Reply-To: <546168.patch.606eb3062d6a@nixpkgs.nixlore.dev>
References: <546168@nixpkgs.nixlore.dev> <546168.patch.606eb3062d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546168#discussion_r3661338275
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -88,6 +95,7 @@ let
>            maintainers = with lib.maintainers; [
>              felixsinger
>              jmbaur
> +            ninelore

I'm not in favor of this. Sorry. I would prefer to work with you just in reviews for now. Please remove.
