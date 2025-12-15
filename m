From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kernel updates for 2025-12-06
Date: Mon, 15 Dec 2025 06:44:39 +0000
Message-ID: <468543.c3653742032@nixpkgs.nixlore.dev>
In-Reply-To: <468543@nixpkgs.nixlore.dev>
References: <468543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468543#issuecomment-3653742032
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we just mark it something like this?
```nix
meta.broken = true; # looking for nixpkgs maintainer
``` 
EDIT: though the fact that it breaks often... probably means that no users care anymore anyway.
https://hydra.nixos.org/job/nixpkgs/unstable/linuxKernel.packages.linux_5_10.kernel.x86_64-linux/all
