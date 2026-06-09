From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_4_0: add option to use custom EC curves again
Date: Tue, 09 Jun 2026 12:02:25 +0000
Message-ID: <513096.rc3380406038@nixpkgs.nixlore.dev>
In-Reply-To: <513096.patch.5501701fda18@nixpkgs.nixlore.dev>
References: <513096@nixpkgs.nixlore.dev> <513096.patch.5501701fda18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513096#discussion_r3380406038
X-GitHub-Login: mweinelt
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

wrapping after 49 chars seems excessive.
