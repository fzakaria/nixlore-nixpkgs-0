From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] warpgate 0.18.0 -> 0.23.1
Date: Wed, 22 Apr 2026 01:55:53 +0000
Message-ID: <511976.rc3121174731@nixpkgs.nixlore.dev>
In-Reply-To: <511976.rc3120793283@nixpkgs.nixlore.dev>
References: <511976@nixpkgs.nixlore.dev> <511976.rc3120793283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511976#discussion_r3121174731
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/warpgate.nix b/nixos/modules/services/security/warpgate.nix
> @@ -62,12 +65,40 @@ in
> [...]
> +                    default = false;
> +                    type = bool;
>                    };
>                    provider = mkOption {
> -                    description = "SSO provider configurations.";
> +                    description = ''
> +                      SSO provider configurations.
> +                      See [here](https://github.com/warp-tech/warpgate/blob/main/config-schema.json#L430) for all acceptable options.

TBH I'm not sure it I should refer to this highly technical(?) file, let me update it with 0.23.2 released today.
