From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: add arrayOf type
Date: Mon, 13 Oct 2025 15:12:44 +0000
Message-ID: <451499.rc2426634240@nixpkgs.nixlore.dev>
In-Reply-To: <451499.patch.26b3346c93d1@nixpkgs.nixlore.dev>
References: <451499@nixpkgs.nixlore.dev> <451499.patch.26b3346c93d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451499#discussion_r2426634240
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -766,6 +766,19 @@ let
>            substSubModules = m: nonEmptyListOf (elemType.substSubModules m);
>          };
>  
> +      arrayOf =

naming suggestion: could be `tuple` or something more distinct from `listOf`.
`arrayOf` might be easy to confuse with `listOf` no real semantic difference in those names

EDIT: we might want to reserve `tuple` for heterogeneous types. Maybe `listOfSize` ?
