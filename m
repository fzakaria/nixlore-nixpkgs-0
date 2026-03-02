From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add type signature to some of the functions and normalize existing ones
Date: Mon, 02 Mar 2026 18:38:21 +0000
Message-ID: <495873.rc2874048283@nixpkgs.nixlore.dev>
In-Reply-To: <495873.patch.e394a579b01a@nixpkgs.nixlore.dev>
References: <495873@nixpkgs.nixlore.dev> <495873.patch.e394a579b01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495873#discussion_r2874048283
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -215,6 +221,12 @@ in
>      `y`
>  
>      : 2\. Function argument
> +
> +    # Type
> +
> +    ```
> +    and :: bool -> bool -> bool

```suggestion
    and :: Bool -> Bool -> Bool
```
