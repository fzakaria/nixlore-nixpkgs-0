From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Mon, 19 Jan 2026 00:04:14 +0000
Message-ID: <481473.rc2702885196@nixpkgs.nixlore.dev>
In-Reply-To: <481473.patch.65c1c008f252@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.patch.65c1c008f252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r2702885196
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -50,6 +50,55 @@ let
>        (lib.concatStringsSep " ")
>      ];
>  
> +  # Converts an IPv4 address literal to a list of bits
> +  parseAddr.ipv4 =

This should probably be added to `lib.network` and documented.
