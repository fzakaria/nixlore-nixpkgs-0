From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 10:21:50 +0000
Message-ID: <487045.rc2779092770@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2779083069@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2779083069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2779092770
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-millennium/package.nix b/pkgs/by-name/st/steam-millennium/package.nix
> @@ -9,34 +8,18 @@ let
>      millennium
>      libPkgs.openssl
>    ];
> -
>    millenniumEnv = {
> -    OPENSSL_CONF = "/dev/null";
> -    STEAM_RUNTIME_LOGGER = "0";

They were used in the arch package, so I had added them quite a while back, so I tried removing them and nothing changed haha
