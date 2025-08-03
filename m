From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: 5.14.0.2 -> 5.15.0.1, maintainers: add iedame
Date: Sun, 03 Aug 2025 02:24:23 +0000
Message-ID: <430357.rc2249491885@nixpkgs.nixlore.dev>
In-Reply-To: <430357.patch.eb5ea5ac8fe4@nixpkgs.nixlore.dev>
References: <430357@nixpkgs.nixlore.dev> <430357.patch.eb5ea5ac8fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430357#discussion_r2249491885
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megasync/package.nix b/pkgs/by-name/me/megasync/package.nix
> @@ -148,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
>        "i686-linux"
>        "x86_64-linux"
>      ];
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ ];

This hunk is unnecessary tho (I'm going commit by commit, ignore the "Outdated" label)
