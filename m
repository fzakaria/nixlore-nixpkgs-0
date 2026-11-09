From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: various cleanups
Date: Mon, 09 Nov 2026 20:29:24 +0000
Message-ID: <574925.rc4517619332@nixpkgs.nixlore.dev>
In-Reply-To: <574925.patch.b728b307f05c@nixpkgs.nixlore.dev>
References: <574925@nixpkgs.nixlore.dev> <574925.patch.b728b307f05c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574925#discussion_r4517619332
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -87,30 +76,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      theoparis
> +      whispersofthedawn
> +    ];
> +    pkgConfigModules = [
> +      "aws-lc"
> +      "libcrypto"
> +      "libssl"
> +      "openssl"

```suggestion
      "libcrypto-awslc"
      "libssl-awslc"
```

This package provides `aws-lc.pc`, `libcrypto-awslc.pc`, and `libssl-awslc`, not `libcrypto.pc`, `libssl.pc`, or `openssl.pc`.
