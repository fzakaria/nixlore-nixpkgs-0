From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: Refactor options and output
Date: Tue, 14 Jul 2026 18:48:11 +0000
Message-ID: <512577.rc3581772990@nixpkgs.nixlore.dev>
In-Reply-To: <512577.rc3471804378@nixpkgs.nixlore.dev>
References: <512577@nixpkgs.nixlore.dev> <512577.rc3471804378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512577#discussion_r3581772990
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/nspawn.nix b/nixos/modules/system/boot/systemd/nspawn.nix
> @@ -102,49 +102,97 @@ let
> [...]
> +          description = ''
> +            Extra config for an nspawn-unit that is generated via `nix-build`.
> +            This is necessary since nspawn doesn't support overrides in
> +            `/etc/systemd/nspawn` natively and sometimes a derivation
> +            is needed for configs (e.g. to determine all needed store-paths to bind-mount
> +            into a machine).
> +          '';
> +        };

I disabled the feature and removed that stuff from this change.
