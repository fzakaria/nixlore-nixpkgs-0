From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Sat, 06 Dec 2025 20:29:35 +0000
Message-ID: <468378.rc2595426187@nixpkgs.nixlore.dev>
In-Reply-To: <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2595426187
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +    - [licenses] Licenses which should be checked if they are included
> +    - [license] License to check if it included one of the other licenses
> +  */
> +  containsLicenses = licenses: recCheck' (x: lib.lists.elem x licenses);
> +
> +  /**
> +    Convert a licenses to an SPDX license expression string

```suggestion
    Convert a license expression to an SPDX license expression string
```
