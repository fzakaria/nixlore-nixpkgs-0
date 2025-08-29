From: "ronjinger" <ronjinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: Allow 9p cache to be configured
Date: Fri, 29 Aug 2025 01:30:43 +0000
Message-ID: <438079.rc2308903130@nixpkgs.nixlore.dev>
In-Reply-To: <438079.patch.e230b9e02b27@nixpkgs.nixlore.dev>
References: <438079@nixpkgs.nixlore.dev> <438079.patch.e230b9e02b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438079#discussion_r2308903130
X-GitHub-Login: ronjinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -911,6 +911,23 @@ in
> [...]
> +      type = types.enum [
> +        "loose"
> +        "none"
> +        "fscache"
> +      ];
> +      default = "loose";
> +      description = ''
> +        Type of 9p cache to use when mounting host nix store. "none" provides no

```suggestion
        Type of 9p cache to use when mounting host nix store. "none" provides
```
