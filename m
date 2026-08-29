From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.12.1 -> 0.12.8
Date: Sat, 29 Aug 2026 09:07:11 +0000
Message-ID: <557495.rc3886112698@nixpkgs.nixlore.dev>
In-Reply-To: <557495.patch.8923dec2799a@nixpkgs.nixlore.dev>
References: <557495@nixpkgs.nixlore.dev> <557495.patch.8923dec2799a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557495#discussion_r3886112698
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm_11;
>      fetcherVersion = 4;
> -    hash = "sha256-MTB3PWV0PP0yJ9tJFgtV1TBm1E06Sa/ZfsCSQHCHSss=";
> +    hash = "sha256-zEq7gAPixg8P9DeRtEKS0rCVlphJfBSVl7LOvvAQj+g=";

Could you verify that this hash is correct?

```shellSession
error: hash mismatch in fixed-output derivation '/nix/store/dg6ncjy0g92yqqbqxxs7w64yjsyr28nb-readest-pnpm-deps.drv':
         specified: sha256-zEq7gAPixg8P9DeRtEKS0rCVlphJfBSVl7LOvvAQj+g=
            got:    sha256-eokFJOKCzFbVSCsXdTp3EmO4MRLkyfDCcwKl9w5FNj8=
error: Cannot build '/nix/store/mzmfwrd0k8ahkfyzsdbrc5v0dfb9dc7y-readest-0.12.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mczy2n493gsagiiv0cbi61004j0580cb-readest-0.12.6
```
