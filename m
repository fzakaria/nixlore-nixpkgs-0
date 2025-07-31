From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Thu, 31 Jul 2025 08:27:16 +0000
Message-ID: <426875.rc2244714132@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2244151328@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2244151328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2244714132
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

Agreed. I can use the official examples insead: https://docs.crowdsec.net/docs/whitelist/format#whitelist-directives
