From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/zammad: various refactorings
Date: Fri, 20 Nov 2026 16:28:43 +0000
Message-ID: <583972.rc4644951618@nixpkgs.nixlore.dev>
In-Reply-To: <583972.patch.8ca2a2cece6d@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev> <583972.patch.8ca2a2cece6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972#discussion_r4644951618
X-GitHub-Login: Radvendii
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

Is `containers` rather than `nodes` a new thing in tests, or have I just missed it this whole time? Where can I read more about it?
