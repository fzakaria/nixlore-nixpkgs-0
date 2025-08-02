From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Sat, 02 Aug 2025 14:44:02 +0000
Message-ID: <426875.rc2249269480@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2244151328@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2244151328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2249269480
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,945 @@
> [...]
> +                      description = "Whitelist my reverse DNS";
> +                      whitelist = {
> +                        reason = "Don't ban me";
> +                        expression = [
> +                          "evt.Enriched.reverse_dns endsWith '.local.'"
> +                        ];
> +                      };
> +                    }

Alright. I chose this example to use as the example in the nix code: https://docs.crowdsec.net/docs/whitelist/format#whitelist-configuration-example
