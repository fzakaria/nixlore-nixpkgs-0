From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/zammad: various refactorings
Date: Fri, 20 Nov 2026 22:28:50 +0000
Message-ID: <583972.rc4648428755@nixpkgs.nixlore.dev>
In-Reply-To: <583972.rc4644951618@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev> <583972.rc4644951618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972#discussion_r4648428755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zammad.nix b/nixos/tests/zammad.nix
> @@ -8,26 +8,19 @@
>      netali
>    ];
>  
> -  nodes.machine = {
> -    virtualisation = {
> -      memorySize = 2048;
> +  containers.machine = {

containers are using systemd nspawn containers instead of vms
