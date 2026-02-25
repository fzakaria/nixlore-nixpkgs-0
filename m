From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: fix build with gcc 15
Date: Wed, 25 Feb 2026 23:13:20 +0000
Message-ID: <489238.rc2855970732@nixpkgs.nixlore.dev>
In-Reply-To: <489238.patch.e85c15a0beaa@nixpkgs.nixlore.dev>
References: <489238@nixpkgs.nixlore.dev> <489238.patch.e85c15a0beaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489238#discussion_r2855970732
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rc/package.nix b/pkgs/by-name/rc/rc/package.nix
> @@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "man"
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
> +

Can you pull this patch instead?

https://github.com/rakitzis/rc/commit/2bab312ea11cb77d2654a731357842971c0b5d18
