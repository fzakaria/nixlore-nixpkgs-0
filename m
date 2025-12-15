From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.literalExpression: tag generated code blocks with `nix`, add usage example and describe function arg; lib.literalCode: init
Date: Mon, 15 Dec 2025 18:33:08 +0000
Message-ID: <467878.rc2620433989@nixpkgs.nixlore.dev>
In-Reply-To: <467878.rc2620429526@nixpkgs.nixlore.dev>
References: <467878@nixpkgs.nixlore.dev> <467878.rc2620429526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467878#discussion_r2620433989
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -672,11 +672,30 @@ rec {
> [...]
> +    :::
> +
>      # Inputs
>  
>      `text`
>  
> -    : 1\. Function argument
> +    : 1\. The text to render as a Nix expression

Format is described here. Sorry for the confusion. We should fix all the code places to prevent further spread of other formats.

https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#function-arguments
