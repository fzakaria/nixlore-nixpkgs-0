From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.microhs: 0.15.4.0 -> 0.16.8.0
Date: Sat, 14 Nov 2026 18:52:15 +0000
Message-ID: <570645.rc4575176826@nixpkgs.nixlore.dev>
In-Reply-To: <570645.rc4274965573@nixpkgs.nixlore.dev>
References: <570645@nixpkgs.nixlore.dev> <570645.rc4274965573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570645#discussion_r4575176826
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/common.nix b/pkgs/development/compilers/microhs/common.nix
> @@ -30,8 +30,7 @@ let
>      patches = [
>        ./patches/hugs.patch
>        ./patches/hugs-viewpatterns.patch
> -    ]
> -    ++ lib.optional stdenv.hostPlatform.isGnu ./patches/link-math.patch;

Unless there are other uses I'm unaware of, yes, it should.
