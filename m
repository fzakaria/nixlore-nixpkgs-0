From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 20:42:12 +0000
Message-ID: <475836.rc2699912753@nixpkgs.nixlore.dev>
In-Reply-To: <475836.rc2699664951@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.rc2699664951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2699912753
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -918,4 +932,171 @@ rec {
> [...]
> +              default = null;
> +            };
> +            data = mkOption {
> +              type = nullOr str;
> +              description = "The credential data. If given, the credential will be consumed via `SetCredential[Encrypted]`";
> +              default = null;
> +            };
> +            reference = mkOption {

I'll make the descriptions a bit more clear that they're supposed to be mutually exclusive.
