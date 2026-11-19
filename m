From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualization: virtualisation.useEFIBoot and virtualisation.qemu do not exist
Date: Thu, 19 Nov 2026 19:53:28 +0000
Message-ID: <536051.c7020489022@nixpkgs.nixlore.dev>
In-Reply-To: <536051@nixpkgs.nixlore.dev>
References: <536051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536051#issuecomment-7020489022
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The search also shows [`virtualisation.useSecureBoot`](https://search.nixos.org/options?channel=26.05&query=secureboot&type=options#show=option%253Avirtualisation.useSecureBoot), but that option is not actually part of the regular option set, but only available when building a VM:
https://github.com/NixOS/nixpkgs/blame/f68407657ad294471eb4b2e65d193df26edf729f/nixos/modules/virtualisation/qemu-vm.nix#L1101-L1107
https://github.com/NixOS/nixpkgs/blame/f68407657ad294471eb4b2e65d193df26edf729f/nixos/modules/virtualisation/qemu-vm.nix#L1-L5

I assume something similar might apply to your case, @secretmango ?
