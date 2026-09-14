From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/cli: add detachArg to toCommandLineGNU
Date: Mon, 14 Sep 2026 21:38:52 +0000
Message-ID: <495240.rc4009843014@nixpkgs.nixlore.dev>
In-Reply-To: <495240.patch.62d29d545757@nixpkgs.nixlore.dev>
References: <495240@nixpkgs.nixlore.dev> <495240.patch.62d29d545757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495240#discussion_r4009843014
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -208,46 +208,131 @@ rec {
> [...]
>      ```
> +    :::
>  
> +    :::{.example}
> +    ## `lib.cli.toCommandLineGNU` usage with `detachArg`
> +
> +    ```nix
> +    cli.toCommandLineGNU

Nit - add `lib` prefix.
