From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.literalExpression: tag generated code blocks with `nix`, add usage example and describe function arg; lib.literalCode: init
Date: Fri, 05 Dec 2025 09:37:46 +0000
Message-ID: <467878.rc2592021757@nixpkgs.nixlore.dev>
In-Reply-To: <467878.patch.56cee4ffd370@nixpkgs.nixlore.dev>
References: <467878@nixpkgs.nixlore.dev> <467878.patch.56cee4ffd370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467878#discussion_r2592021757
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -688,6 +688,34 @@ rec {
> [...]
> +
> +    If you wish to render Nix code, please see `literalExpression`.
> +
> +    # Inputs
> +
> +    `info`
> +
> +    : 1\. Function argument.

Can you explain with a single short sentence what the purpose of each argument is?
```suggestion
    : 1\. Function argument. <- explain what it does ?
```
Seeing this in other places in the docs is a result of arguments beeing not documented. Those where added as placeholders to fix by adding explicit docs.

If you see this in other places, i'd be happy to review a docs fixes.
