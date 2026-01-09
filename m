From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Fri, 09 Jan 2026 16:11:30 +0000
Message-ID: <468378.rc2676771198@nixpkgs.nixlore.dev>
In-Reply-To: <468378.rc2595372902@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.rc2595372902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2676771198
X-GitHub-Login: jopejoe1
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

These should now be way better now that it switched. To using lists
