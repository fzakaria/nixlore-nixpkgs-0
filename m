From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Fri, 28 Aug 2026 15:08:48 +0000
Message-ID: <545150.rc3881689637@nixpkgs.nixlore.dev>
In-Reply-To: <545150.patch.efb8403c4bae@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev> <545150.patch.efb8403c4bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#discussion_r3881689637
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix
> @@ -66,6 +75,13 @@
>          };
>        };
>      };
> +    runtimeConfigFile = {

Is it possible to add this as a specialisation of the simple node? Maybe that is quicker than creating another node/vm?
