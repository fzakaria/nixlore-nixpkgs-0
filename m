From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Tue, 07 Oct 2025 21:12:22 +0000
Message-ID: <426290.rc2411942989@nixpkgs.nixlore.dev>
In-Reply-To: <426290.patch.faad99d91c9d@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev> <426290.patch.faad99d91c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#discussion_r2411942989
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -282,6 +282,45 @@ in
> [...]
> +              description = ''
> +                Package containing the desired kernel module.
> +                Note, the package has to be added to `boot.extraModulePackages` as well.
> +              '';
> +            };
> +
> +            modulePath = mkOption {
> +              type = types.str;

```suggestion
            modulePath = lib.mkOption {
              type = lib.types.str;
```
