From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: fix build with gcc 15
Date: Wed, 25 Mar 2026 23:18:05 +0000
Message-ID: <489238.rc2991611424@nixpkgs.nixlore.dev>
In-Reply-To: <489238.rc2855970732@nixpkgs.nixlore.dev>
References: <489238@nixpkgs.nixlore.dev> <489238.rc2855970732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489238#discussion_r2991611424
X-GitHub-Login: jbedo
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

Done, tests fully functional. Sorry for delay, missed the notification.
