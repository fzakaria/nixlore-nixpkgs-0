From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cfait: init at 1.2.0
Date: Sun, 25 Oct 2026 13:23:46 +0000
Message-ID: <575223.rc4370988406@nixpkgs.nixlore.dev>
In-Reply-To: <575223.rc4370978342@nixpkgs.nixlore.dev>
References: <575223@nixpkgs.nixlore.dev> <575223.rc4370978342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575223#discussion_r4370988406
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  cargoHash = "sha256-t+Ppfw+Zx1fXOksm9IXxrvR6Qoy9bhuEVGtcwrTwD00=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +
> +  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

Use [setup hook](https://github.com/NixOS/nixpkgs/blob/2d3499fbea74d04d03ff289e4ffd1ae8cef2c4fe/pkgs/by-name/ca/cacert/setup-hook.sh) for cacert in tests
