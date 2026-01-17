From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Sat, 17 Jan 2026 08:42:44 +0000
Message-ID: <475836.rc2700782053@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#discussion_r2700782053
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -918,4 +932,203 @@ rec {
> [...]
> +
> +    The `defaultName` argument can be passed to set the default name of the
> +    credential to be loaded, and `readOnlyName` can be used if the service expects a
> +    credential matching a well-known service-defined name.
> +
> +    The `bindPath` argument can be passed as a path for a bind mount local to the
> +    service. This will produce the appropriate `BindPath` setting in the
> +    serviceConfig fragment producedby the option.

typo: `producedby` -> `produced by`
