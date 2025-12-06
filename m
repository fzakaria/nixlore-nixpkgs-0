From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Sat, 06 Dec 2025 23:42:45 +0000
Message-ID: <468378.rc2595668928@nixpkgs.nixlore.dev>
In-Reply-To: <468378.rc2595436784@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.rc2595436784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2595668928
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  /**
> +    Check wether a license is redistributable.
> +
> +    # Example
> +
> +    ```nix
> +    isRedistributable lib.licenses.mit

Added the one from llvm
