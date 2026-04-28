From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: document mkOverride
Date: Tue, 28 Apr 2026 20:53:20 +0000
Message-ID: <512758.rc3157116988@nixpkgs.nixlore.dev>
In-Reply-To: <512758.patch.199ee26b8310@nixpkgs.nixlore.dev>
References: <512758@nixpkgs.nixlore.dev> <512758.patch.199ee26b8310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512758#discussion_r3157116988
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1569,6 +1569,32 @@ let
>    */
>    mkDefinition = args@{ file, value, ... }: args // { _type = "definition"; };
>  
> +  /**
> +    Label a data with an priority.

```suggestion
    Label data with a priority.
```
