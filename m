From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: add clang, fix update script, add myself as maintainer
Date: Wed, 29 Jul 2026 19:46:16 +0000
Message-ID: <546168.rc3677588274@nixpkgs.nixlore.dev>
In-Reply-To: <546168.rc3661338275@nixpkgs.nixlore.dev>
References: <546168@nixpkgs.nixlore.dev> <546168.rc3661338275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546168#discussion_r3677588274
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -88,6 +95,7 @@ let
>            maintainers = with lib.maintainers; [
>              felixsinger
>              jmbaur
> +            ninelore

I think Felix's request here makes sense. I think this is totally fine to add after some more contributions here
