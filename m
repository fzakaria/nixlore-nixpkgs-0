From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.V8: unpin icu
Date: Wed, 15 Jul 2026 00:50:23 +0000
Message-ID: <541719.rc3583685680@nixpkgs.nixlore.dev>
In-Reply-To: <541719.rc3578571953@nixpkgs.nixlore.dev>
References: <541719@nixpkgs.nixlore.dev> <541719.rc3578571953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541719#discussion_r3583685680
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1122,7 +1122,9 @@ let
>      ];
>      V8 = with pkgs; [
>        nodejs-slim_22.libv8

That'll take a while to work through staging though, so if we do that instead of passthru we can merge this into r-updates now and clean it up later.
