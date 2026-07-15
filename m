From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.V8: unpin icu
Date: Wed, 15 Jul 2026 00:40:27 +0000
Message-ID: <541719.rc3583640570@nixpkgs.nixlore.dev>
In-Reply-To: <541719.rc3578571953@nixpkgs.nixlore.dev>
References: <541719@nixpkgs.nixlore.dev> <541719.rc3578571953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541719#discussion_r3583640570
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1122,7 +1122,9 @@ let
>      ];
>      V8 = with pkgs; [
>        nodejs-slim_22.libv8

> We could do that, but maybe propagation is better? I don't really know, because I never work with static libs.

I think this is the best solution, propagating it only for the `libv8` output.
