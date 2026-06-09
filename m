From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Tue, 09 Jun 2026 18:30:24 +0000
Message-ID: <530006.rc3382963569@nixpkgs.nixlore.dev>
In-Reply-To: <530006.patch.12b1c7c2866f@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev> <530006.patch.12b1c7c2866f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#discussion_r3382963569
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/debug.nix b/nixos/modules/hardware/facter/debug.nix
> @@ -76,6 +82,145 @@
> [...]
> +
> +        Examples:
> +          facter-changes .#nixosConfigurations.badxps
> +          facter-changes -I nixos-config=./configuration.nix
> +        EOF
> +        }
> +
> +        is_flake_ref() {

Having a --flake option sounds less cursed
