From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/authentik: init module, nixosTests/authentik: init tests
Date: Tue, 28 Oct 2025 17:31:28 +0000
Message-ID: <456491.rc2470442766@nixpkgs.nixlore.dev>
In-Reply-To: <456491.patch.22feeac991a2@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev> <456491.patch.22feeac991a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491#discussion_r2470442766
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,306 @@
> [...]
> +        message = ''
> +          Authentik needs at least a secret key to run.
> +          Use either the environmentFile or secretFiles.AUTHENTIK_SECRET_KEY to provide one.
> +        '';
> +      }
> +    ];
> +
> +    services.authentik.environment = {

I would also set `AUTHENTIK_OUTPOSTS__DISCOVER` to `false`.
