From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 16:37:12 +0000
Message-ID: <563922.rc4028414975@nixpkgs.nixlore.dev>
In-Reply-To: <563922.rc4027745430@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.rc4027745430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4028414975
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -585,6 +585,23 @@ in
> [...]
> +          options.cache = mkOption {
> +            type = types.enum [
> +              "auto"
> +              "always"
> +              "metadata"
> +              "never"
> +            ];
> +            default = "always";

Good catch. I just didn't want to change whatever was set, I supposed it was deliberate.
