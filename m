From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2modman: 3.2.18 -> 3.2.20
Date: Wed, 21 Oct 2026 19:09:53 +0000
Message-ID: <556060.rc4340864291@nixpkgs.nixlore.dev>
In-Reply-To: <556060.rc4340354726@nixpkgs.nixlore.dev>
References: <556060@nixpkgs.nixlore.dev> <556060.rc4340354726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556060#discussion_r4340864291
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
> @@ -126,8 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ];
>  
> -  passthru.updateScript = ./update.sh;

It's generally best practice to add one, as if there's an update script, `nixpkgs-update` will run that instead of trying to pull metadata from other sources, which can help get updates more quickly. I'd suggest adding one, even if you never use it, since it helps others.
