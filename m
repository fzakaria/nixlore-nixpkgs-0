From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add type signature to some of the functions and normalize existing ones
Date: Mon, 02 Mar 2026 18:30:37 +0000
Message-ID: <495873.rc2874018012@nixpkgs.nixlore.dev>
In-Reply-To: <495873.patch.e394a579b01a@nixpkgs.nixlore.dev>
References: <495873@nixpkgs.nixlore.dev> <495873.patch.e394a579b01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495873#discussion_r2874018012
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -122,6 +146,12 @@ rec {
>      `suffix`
>  
>      : 1\. Function argument
> +
> +    # Type
> +
> +    ```
> +    appendToName :: string -> Derivation -> Derivation

```suggestion
    appendToName :: String -> Derivation -> Derivation
```

Use capital `String` please. To avoid potential confusion with `types.string` 

I think all named types should be capitalized for consistency.
