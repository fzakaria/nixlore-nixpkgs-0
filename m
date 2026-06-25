From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 25 Jun 2026 16:57:53 +0000
Message-ID: <535319.rc3476168651@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3476052512@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3476052512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3476168651
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -140,51 +159,231 @@ in
> [...]
> +                      "file"
> +                    ];
> +                    default = "stdout";
> +                    description = "Log media";
> +                  };
> +                };
> +
> +                config_paths = {

You're welcome https://emojis.tornaxo7.de/pikaThink.png
