From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Sat, 06 Dec 2025 20:26:03 +0000
Message-ID: <468378.rc2595423632@nixpkgs.nixlore.dev>
In-Reply-To: <468378.rc2595413832@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.rc2595413832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2595423632
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -0,0 +1,133 @@
> [...]
> +    # Arguments
> +
> +    - [license] License to check if redistributable
> +  */
> +  isRedistributable = recCheck (x: x.redistributable);
> +
> +  /**
> +    Check wether a licenses are conatined with in a license.

Although, the purpose is kinda the opposite, right? You use this to figure out whether there is a branch that does *not* include i.e. a license incompatible with the one you have?
