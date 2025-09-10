From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualisation/qemu-vm: add support for nix storePaths to virtualisation.diskImage
Date: Wed, 10 Sep 2025 19:12:07 +0000
Message-ID: <441851.rc2337672535@nixpkgs.nixlore.dev>
In-Reply-To: <441851.patch.5e069ba6d07c@nixpkgs.nixlore.dev>
References: <441851@nixpkgs.nixlore.dev> <441851.patch.5e069ba6d07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441851#discussion_r2337672535
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/appliance-repart-image.nix b/nixos/tests/appliance-repart-image.nix
> @@ -92,32 +92,14 @@ in
>            };
>          };
>        };
> +
> +      # Use the store image path directly; qemu-vm.nix will handle making it writable

```suggestion
```
