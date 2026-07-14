From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.V8: unpin icu
Date: Tue, 14 Jul 2026 11:33:43 +0000
Message-ID: <541719.rc3578571953@nixpkgs.nixlore.dev>
In-Reply-To: <541719.patch.cfedb955d87d@nixpkgs.nixlore.dev>
References: <541719@nixpkgs.nixlore.dev> <541719.patch.cfedb955d87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541719#discussion_r3578571953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1122,7 +1122,9 @@ let
>      ];
>      V8 = with pkgs; [
>        nodejs-slim_22.libv8

probably as part of libv8 like libv8.passthru.icu
