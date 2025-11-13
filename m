From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard-go: 0.0.20230223 -> 0.0.20250522 and refactorings
Date: Thu, 13 Nov 2025 22:43:31 +0000
Message-ID: <440959.rc2525165427@nixpkgs.nixlore.dev>
In-Reply-To: <440959.rc2347463484@nixpkgs.nixlore.dev>
References: <440959@nixpkgs.nixlore.dev> <440959.rc2347463484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440959#discussion_r2525165427
X-GitHub-Login: vog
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

Ok, so I just reverted to the finalAttrs pattern.
