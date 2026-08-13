From: "Squawkykaka" <Squawkykaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Thu, 13 Aug 2026 08:25:05 +0000
Message-ID: <533027.rc3773657735@nixpkgs.nixlore.dev>
In-Reply-To: <533027.patch.bb8b5148f12c@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.patch.bb8b5148f12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r3773657735
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncro/package.nix b/pkgs/by-name/nc/ncro/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  env = {
> +    # reqwest (rustls) needs a CA bundle to construct a TLS client, even in
> +    # tests that never make network requests.
> +    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +    # Link nixpkgs c libs, no vendored copies.
> +    OPENSSL_NO_VENDOR = 1;
> +  }

Same thing here
