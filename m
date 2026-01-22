From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 21:10:06 +0000
Message-ID: <482512.rc2718642159@nixpkgs.nixlore.dev>
In-Reply-To: <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2718642159
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,463 @@
> [...]
> +      [
> +        "services"
> +        "traefik"
> +        "dynamic"
> +        "files"
> +      ]
> +    )
> +  ];

Just so there's a note somewhere, if `dynamic.settings` is dropped this should probably give more info on how to migrate - it should probably point to `services.traefik.dynamic.files."NAME".settings`, and/or give a message explaining how to choose a `"NAME"` (aka just make something up)
