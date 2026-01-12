From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Mon, 12 Jan 2026 21:23:59 +0000
Message-ID: <475836.rc2683955898@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2656250742@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2656250742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2683955898
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicle.nix b/nixos/tests/radicle.nix
> @@ -58,165 +64,192 @@ let
> [...]
> -          httpd = {
> -            enable = true;
> -            nginx = {
> -              serverName = seed-tls-certs.domain;
> -              addSSL = true;
> -              sslCertificate = seed-tls-certs.${seed-tls-certs.domain}.cert;
> -              sslCertificateKey = seed-tls-certs.${seed-tls-certs.domain}.key;
> +  makeRadicleTest =

Good idea. Could also add a nixos/integration test at `nixos/tests/systemd-credentials.nix`... Hmm I'm a bit torn, I'll sleep on it.
