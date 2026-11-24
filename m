From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus/virtual-machine: drop old qemuImage builder
Date: Tue, 24 Nov 2026 17:11:50 +0000
Message-ID: <592593.rc4683730240@nixpkgs.nixlore.dev>
In-Reply-To: <592593.rc4683649257@nixpkgs.nixlore.dev>
References: <592593@nixpkgs.nixlore.dev> <592593.rc4683649257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592593#discussion_r4683730240
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus-virtual-machine.nix b/nixos/modules/virtualisation/incus-virtual-machine.nix
> @@ -23,14 +23,6 @@ in
>    ];
>  
>    config = {
> -    system.build.qemuImage = import ../../lib/make-disk-image.nix {

Added an mkRemovedOptionModule:

```
error: The option `system.build.qemuImage' can no longer be used since it's been removed. Use `system.build.repartImage` instead.
```
