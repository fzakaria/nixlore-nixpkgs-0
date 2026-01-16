From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 19:09:55 +0000
Message-ID: <475836.rc2699664951@nixpkgs.nixlore.dev>
In-Reply-To: <475836.r3672310790@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev> <475836.r3672310790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2699664951
X-GitHub-Login: ju1m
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

Cannot `ImportCredential=` be used if only `name` is given without `path` or `data`?
