From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: 2.7.0 -> 2.7.1
Date: Sun, 01 Feb 2026 05:41:50 +0000
Message-ID: <485849.rc2750580986@nixpkgs.nixlore.dev>
In-Reply-To: <485849.patch.0f2dbdd32823@nixpkgs.nixlore.dev>
References: <485849@nixpkgs.nixlore.dev> <485849.patch.0f2dbdd32823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485849#discussion_r2750580986
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubihsm-shell/package.nix b/pkgs/by-name/yu/yubihsm-shell/package.nix
> @@ -63,14 +54,21 @@ stdenv.mkDerivation (finalAttrs: {
>      libiconv
>    ];
>  
> -  preBuild = lib.optionalString stdenv.hostPlatform.isLinux ''

Not necessary anymore, it's still linked with pcsclite
