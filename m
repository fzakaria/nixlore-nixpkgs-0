From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redlib: Make into modular service
Date: Mon, 12 Jan 2026 20:33:18 +0000
Message-ID: <475372.rc2683822204@nixpkgs.nixlore.dev>
In-Reply-To: <475372.patch.b45307bdcf55@nixpkgs.nixlore.dev>
References: <475372@nixpkgs.nixlore.dev> <475372.patch.b45307bdcf55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475372#discussion_r2683822204
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redlib.nix b/nixos/modules/services/misc/redlib.nix
> @@ -39,121 +29,47 @@ in
> [...]
>      )
> -  ];
> +  ]
> +  ++
> +    map
> +      (
> +        opt:
> +        mkAliasOptionModule

Do these generated decls copy the docs? We should keep normal docs for the traditional style service.
