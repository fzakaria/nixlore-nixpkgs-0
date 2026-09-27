From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: document mkOverride
Date: Sun, 27 Sep 2026 10:21:50 +0000
Message-ID: <512758.rc4114971426@nixpkgs.nixlore.dev>
In-Reply-To: <512758.patch.199ee26b8310@nixpkgs.nixlore.dev>
References: <512758@nixpkgs.nixlore.dev> <512758.patch.199ee26b8310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512758#discussion_r4114971426
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1595,17 +1595,65 @@ let
>    */
>    mkDefinition = args@{ file, value, ... }: args // { _type = "definition"; };
>  
> +  /**
> +    Labels a definition with a priority.
> +    See the documentation of `filterOverrides` for the interpretation of the priority value.
> +    Nesting this function would lead to an invalid definition.

```suggestion
    Nesting this function usually leads to an invalid definition.
```

technically not always
