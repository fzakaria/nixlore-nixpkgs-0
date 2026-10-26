From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 11:59:56 +0000
Message-ID: <566901.rc4376957791@nixpkgs.nixlore.dev>
In-Reply-To: <566901.rc4376925539@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.rc4376925539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4376957791
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/dns.nix b/nixos/tests/podman/dns.nix
> @@ -0,0 +1,65 @@
> [...]
> +    };
> +    dns_firewalld = {
> +      virtualisation.podman = {
> +        enable = true;
> +        defaultNetwork.settings.dns_enabled = true;
> +      };
> +
> +      networking.firewall.backend = "firewalld";

I don't know very much about firewalld, does it require nftables to be enabled as well?
