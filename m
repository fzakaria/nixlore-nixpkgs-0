From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.configobj: init
Date: Tue, 16 Jun 2026 05:53:17 +0000
Message-ID: <531952.rc3418422982@nixpkgs.nixlore.dev>
In-Reply-To: <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
References: <531952@nixpkgs.nixlore.dev> <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531952#discussion_r3418422982
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -322,6 +322,14 @@ have a predefined type and string generator already declared under
> [...]
>  
> +  `pkgs.formats.configobj` { }
> +
> +  :   A function taking an attribute set with values
> +
> +  It returns a set with ConfigObj-specific attributes `type` and `generate` as specified [below](#pkgs-formats-result).
> +  The type of the input is an attribute mapping supporting both atoms and nested attribute sets (sections/subsections), as supported by ConfigObj.
> +  The renderer is based on Python's `configobj` module.

Sorry I was vague in my earlier review. Looking at this in-context, the indentation should be:

```suggestion
`pkgs.formats.configobj` { }

:   A function taking an attribute set with values

    It returns a set with ConfigObj-specific attributes `type` and `generate` as specified [below](#pkgs-formats-result).
    The type of the input is an attribute mapping supporting both atoms and nested attribute sets (sections/subsections), as supported by ConfigObj.
    The renderer is based on Python's `configobj` module.
```
