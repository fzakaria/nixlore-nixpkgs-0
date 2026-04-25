From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: expanded error message when no options defined
Date: Sat, 25 Apr 2026 22:04:20 +0000
Message-ID: <512256.rc3142642951@nixpkgs.nixlore.dev>
In-Reply-To: <512256.patch.2488c0d414f9@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev> <512256.patch.2488c0d414f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256#discussion_r3142642951
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -361,6 +361,12 @@ let
>                  ${baseMsg}
>  
>                  It seems as if you're trying to declare an option by placing it into `config' rather than `options'!
> +                This can also occur when a `config` value is defined without a corresponding option declaration.
> +
> +                To resolve this, verify that:
> +                - The option is declared in `options', not `config'.

```suggestion
                - The option is declared in `options', not only `config'.
```

Maybe remind of the terminology:

```suggestion
                - The option is declared in `options', not only defined in `config'.
```
