From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Thu, 26 Feb 2026 13:57:42 +0000
Message-ID: <493244.rc2859196263@nixpkgs.nixlore.dev>
In-Reply-To: <493244.rc2858760384@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev> <493244.rc2858760384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#discussion_r2859196263
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -436,6 +436,82 @@ let
>              router.wait_until_succeeds("ping -c 1 192.168.1.3")
>        '';
>      };
> +    ipvlan = {
> +      name = "IPVLAN";
> +      nodes.router = router;

Ok, now I understand what you need. My thought on this was:
"Sure can the host access its own IP, but can other hosts access it? :thinking:"
