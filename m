From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Mon, 17 Aug 2026 07:48:24 +0000
Message-ID: <552774.rc3794622607@nixpkgs.nixlore.dev>
In-Reply-To: <552774.patch.de829fca8c2e@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev> <552774.patch.de829fca8c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#discussion_r3794622607
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -424,6 +434,14 @@ in
> [...]
> +      "virtualisation"
> +      "msize"
> +    ] "9p was replaced with virtiofs and thus this option is obsolete.")
> +    (mkRemovedOptionModule [
> +      "virtualisation"
> +      "nixStore9pCache"
> +    ] "9p was replaced with virtiofs and thus this option is obsolete.")
>    ];

We also need to issue a warning for virtualisation.diskImage.securityModel
