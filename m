From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.ron: init
Date: Wed, 22 Jul 2026 03:11:35 +0000
Message-ID: <440544.rc3627156627@nixpkgs.nixlore.dev>
In-Reply-To: <440544.rc3627031257@nixpkgs.nixlore.dev>
References: <440544@nixpkgs.nixlore.dev> <440544.rc3627031257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440544#discussion_r3627156627
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ron.nix b/lib/ron.nix
> @@ -0,0 +1,741 @@
> [...]
> +    options
> +    : Options attribute set containing:
> +      - `indent`: Indentation string to use (defaults to empty string, which uses 4 spaces per level)
> +
> +    value
> +    : The Nix value to convert to RON format
> +  */
> +  toRON =

There is no package for that currently, I can probably create it just fine, but not sure how better that would be
