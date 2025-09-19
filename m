From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: Enable tests, add missing patch comments
Date: Fri, 19 Sep 2025 11:53:40 +0000
Message-ID: <443190.rc2362649818@nixpkgs.nixlore.dev>
In-Reply-To: <443190.patch.a31a53ecffd7@nixpkgs.nixlore.dev>
References: <443190@nixpkgs.nixlore.dev> <443190.patch.a31a53ecffd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443190#discussion_r2362649818
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -367,12 +372,15 @@ in
>      hash = "sha256-39135OobV/86bb3msL3D8x21rJnn/dTq+eH7tuwtuM4=";
>  
>      patches = [
> +      # Support for NIX_SSL_CERT_FILE, motivation unclear:

Motivation for this patch is given here: https://github.com/NixOS/nixpkgs/commit/942dbf89c6120cb5b52fb2ab456855d1fbf2994e
