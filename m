From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 29 Sep 2025 13:39:13 +0000
Message-ID: <446307.rc2388023467@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2386273096@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2386273096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2388023467
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -843,119 +817,144 @@ in
> [...]
> +                type = "L+";
> +                argument = lib.strings.normalizePath "${configFile}";
>                };
> -            }) localNotificationsMap
> -          );
> +            };
> +          }
> +        ;

> (...) does not allow changing any existing entry.

May I ask what you mean with that? You can remove the entry from the `rules` list or change the type and so on, so I'd say that you can change existing entries? https://tornaxo7.de/emojis/thonk.png

Nevertheless, I'll see how to clean that up.
