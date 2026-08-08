From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add missing types from the referenced compression configs
Date: Sat, 08 Aug 2026 18:39:51 +0000
Message-ID: <547038.rc3741337902@nixpkgs.nixlore.dev>
In-Reply-To: <547038.patch.e03c04e68991@nixpkgs.nixlore.dev>
References: <547038@nixpkgs.nixlore.dev> <547038.patch.e03c04e68991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547038#discussion_r3741337902
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-compression.nix b/nixos/tests/nginx-compression.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "png"
> +    "zip"
> +  ];
> +in
> +{
> +  name = "nginx-compression";
> +
> +  nodes.machine =

This can be a container test.
