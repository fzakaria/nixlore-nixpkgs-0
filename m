From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_4_0: add option to use custom EC curves again
Date: Tue, 09 Jun 2026 12:55:14 +0000
Message-ID: <513096.rc3380747190@nixpkgs.nixlore.dev>
In-Reply-To: <513096.rc3380406038@nixpkgs.nixlore.dev>
References: <513096@nixpkgs.nixlore.dev> <513096.rc3380406038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513096#discussion_r3380747190
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -11,6 +11,10 @@
>    cryptodev,
>    withZlib ? false,
>    zlib,
> +  # allow usage of fully specified curves instead
> +  # of only named curves
> +  # (first disabled in 4.0.0 by default)
> +  enableExplicitCurves ? false,

https://github.com/NixOS/nixpkgs/blob/f88a9da36033019aff6a42323370da8886235b2b/CONTRIBUTING.md?plain=1#L686-L690
