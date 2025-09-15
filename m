From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: Enable tests, add missing patch comments
Date: Mon, 15 Sep 2025 15:34:19 +0000
Message-ID: <443190.rc2349397142@nixpkgs.nixlore.dev>
In-Reply-To: <443190.patch.a31a53ecffd7@nixpkgs.nixlore.dev>
References: <443190@nixpkgs.nixlore.dev> <443190.patch.a31a53ecffd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443190#discussion_r2349397142
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -390,12 +400,15 @@ in
>      hash = "sha256-UpBDsVz/pfNgd6TQr4Pz3jmYBxgdYHRB1zQZbYibZB8=";
>  
>      patches = [
> +      # Support for NIX_SSL_CERT_FILE, motivation unclear:
> +      # https://github.com/NixOS/nixpkgs/issues/385955

:+1:
