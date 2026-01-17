From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sat, 17 Jan 2026 08:46:26 +0000
Message-ID: <475836.rc2700783785@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2700783785
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -918,4 +932,203 @@ rec {
> [...]
> +    The option may also be instantiated with an attribute set, in which case the
> +    `name` may be given to override the default, and `encrypted` may be set to
> +    indicate that the credential was encrypted with `systemd-creds`.
> +
> +    One of the following attributes may also be defined: `path` as a path to a file
> +    containing the secret, which is then loaded into the service with
> +    `LoadCredential[Encrypted]`; `data` as the raw secret bytes, in which case the
> +    secret is loaded into the service with `SetCredential[Encrypted]`. `reference` as

I think `reference` has been replaced by `rename`
