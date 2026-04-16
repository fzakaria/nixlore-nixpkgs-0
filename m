From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Thu, 16 Apr 2026 23:02:09 +0000
Message-ID: <482922.rc3096869672@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3096869672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/komodo-periphery.nix b/nixos/tests/komodo-periphery.nix
> @@ -5,22 +5,123 @@
> [...]
> +          inbound.port = 8121;
> +          inbound.ssl.enable = false;
> +          auth.privateKey = "file:/var/lib/komodo-periphery/keys/test.key";
> +          auth.corePublicKeys = [ "MCowBQYDK2VuAyEATZgrjGHeF0KJUe0+n77+qAWOg3YzEzXOmQWaRgO3OGQ=" ];
> +        };
> +      };
> +
> +    # Test 3: Outbound mode configuration

Can't we combine 2 and 3?
