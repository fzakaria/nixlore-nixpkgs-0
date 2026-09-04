From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Fri, 04 Sep 2026 10:31:48 +0000
Message-ID: <557765.rc3933131115@nixpkgs.nixlore.dev>
In-Reply-To: <557765.rc3911924912@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.rc3911924912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3933131115
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
> @@ -0,0 +1,232 @@
> [...]
> +            lib.types.int
> +            lib.types.str
> +          ]
> +        );
> +      };
> +      default = { };
> +      example = {
> +        LOG_LEVEL = "debug";

Added BASE_URL = "https://zerobyte.example.com"; to the settings example.
