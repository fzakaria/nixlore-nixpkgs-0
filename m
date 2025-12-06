From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Sat, 06 Dec 2025 21:58:33 +0000
Message-ID: <468378.rc2595579977@nixpkgs.nixlore.dev>
In-Reply-To: <468378.rc2595378431@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.rc2595378431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2595579977
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -0,0 +1,133 @@
> [...]
> +  /**
> +    Check wether a license is unfree.
> +
> +    # Example
> +
> +    ```nix
> +    isUnfree lib.licenses.mit
> +    => true

Whoops, can switch that to `isFree` :)
