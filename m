From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.V8: unpin icu
Date: Tue, 14 Jul 2026 12:03:46 +0000
Message-ID: <541719.rc3578764633@nixpkgs.nixlore.dev>
In-Reply-To: <541719.rc3578571953@nixpkgs.nixlore.dev>
References: <541719@nixpkgs.nixlore.dev> <541719.rc3578571953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541719#discussion_r3578764633
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1122,7 +1122,9 @@ let
>      ];
>      V8 = with pkgs; [
>        nodejs-slim_22.libv8

We could do that, but maybe propagation is better? I don't really know, because I never work with static libs.
