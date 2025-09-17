From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard-go: 0.0.20230223 -> 0.0.20250522 and refactorings
Date: Wed, 17 Sep 2025 14:48:26 +0000
Message-ID: <440959.rc2355797330@nixpkgs.nixlore.dev>
In-Reply-To: <440959.rc2347463484@nixpkgs.nixlore.dev>
References: <440959@nixpkgs.nixlore.dev> <440959.rc2347463484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440959#discussion_r2355797330
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
> @@ -6,30 +6,26 @@
>    wireguard-go,
>  }:
>  
> +let
> +  version = "0.0.20250522";

Yeah, I’m not sure why reverting it was done when it was already there. (If we can make the style guide more obvious on this, I guess we should.)
