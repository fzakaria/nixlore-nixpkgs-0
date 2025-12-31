From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: fix broken Generic Synth
Date: Wed, 31 Dec 2025 01:55:46 +0000
Message-ID: <475182.rc2654613771@nixpkgs.nixlore.dev>
In-Reply-To: <475182.patch.2844dcd1a540@nixpkgs.nixlore.dev>
References: <475182@nixpkgs.nixlore.dev> <475182.patch.2844dcd1a540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475182#discussion_r2654613771
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -53,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
>        # patch context
>        bindir = null;
>      })
> +    (fetchpatch {
> +      name = "use-binsh.patch";
> +      url = "https://github.com/brailcom/speechd/commit/66d5fe65cffd4c0ce9cfb4c6d292866ed8726999.diff";
> +      sha256 = "sha256-7R5BH6QmxovvtXoH/T76qu6YMfm1HE+CA0eB0mzwmfY=";

And small nit

```suggestion
      hash = "sha256-7R5BH6QmxovvtXoH/T76qu6YMfm1HE+CA0eB0mzwmfY=";
```
