From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Sat, 06 Dec 2025 19:39:43 +0000
Message-ID: <468378.rc2595372902@nixpkgs.nixlore.dev>
In-Reply-To: <468378.patch.dbdb37908f53@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.patch.dbdb37908f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2595372902
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/operators.nix b/lib/licenses/operators.nix
> @@ -0,0 +1,85 @@
> [...]
> +    ```
> +    OR :: AttrSet -> AttrSet -> AttrSet
> +    ```
> +
> +    # Arguments
> +
> +    - [base] Possible license to chose from
> +    - [mod] Other possible license to chose from

Nit: I'd prefer a more descriptive name be used for this parameter and attribute name
