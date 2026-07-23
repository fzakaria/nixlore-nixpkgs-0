From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-enso-os-greeter: drop
Date: Thu, 23 Jul 2026 13:11:00 +0000
Message-ID: <543492.c5058777131@nixpkgs.nixlore.dev>
In-Reply-To: <543492@nixpkgs.nixlore.dev>
References: <543492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543492#issuecomment-5058777131
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to use enso will now throw an actual error text:
```
error:
Failed assertions:
- The option definition `services.xserver.displayManager.lightdm.greeters.enso' in `/home/grimmauld/coding/nixpkgs/nixos/tests/simple-vm.nix' no longer has any effect; please remove it.
services.xserver.displayManager.lightdm.greeters.enso has been removed following removal of the corresponding package.
```
