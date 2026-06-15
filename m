From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.configobj: init
Date: Mon, 15 Jun 2026 22:02:17 +0000
Message-ID: <531952.rc3416831965@nixpkgs.nixlore.dev>
In-Reply-To: <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
References: <531952@nixpkgs.nixlore.dev> <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531952#discussion_r3416831965
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -322,6 +322,16 @@ have a predefined type and string generator already declared under
>  
>      The attribute `lib.type.atom` contains the used INI atom.
>  
> +  `pkgs.formats.configobj` { }
> +
> +  :   A function taking an attribute set with values
> +
> +    It returns a set with ConfigObj-specific attributes `type` and `generate`

It looks like the indentation isn't aligned correctly? It should either align with the `:` if this is separate to the definition-list, or it should align with "A function" if it is part of the definition-value.
