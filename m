From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Sat, 06 Dec 2025 22:31:06 +0000
Message-ID: <468378.rc2595631902@nixpkgs.nixlore.dev>
In-Reply-To: <468378.rc2595366631@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.rc2595366631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2595631902
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -0,0 +1,133 @@
> [...]
> +        recCheck check attrs.base && recCheck check attrs.mod
> +      else if attrs.operator == "WITH" then
> +        recCheck check attrs.base && recCheck check attrs.mod
> +      else
> +        throw "Unknown license operator"
> +    else
> +      throw "Unknown license type or legacy license";
> +  recCheck' =

One being for reciprocal (not sure if this is the correct word) conditions and one for permissive conditions.
