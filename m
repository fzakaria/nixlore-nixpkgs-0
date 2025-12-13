From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add options to configure stage 1 and stage 2 boot greetings
Date: Sat, 13 Dec 2025 06:22:02 +0000
Message-ID: <464685.rc2616122252@nixpkgs.nixlore.dev>
In-Reply-To: <464685.rc2593727804@nixpkgs.nixlore.dev>
References: <464685@nixpkgs.nixlore.dev> <464685.rc2593727804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464685#discussion_r2616122252
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
> @@ -87,6 +87,15 @@ in
>          '';
>        };
> 
> +      stage2Greeting = mkOption {
> +        type = types.str;
> +        default = "<<< ${config.system.nixos.distroName} Stage 2 >>>";
> +        defaultText = lib.literalExpression ''"<<< ''${config.system.nixos.distroName} Stage 2 >>>"'';

resolved
