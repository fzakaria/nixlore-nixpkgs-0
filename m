From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add missing linkConfig options to type checker
Date: Sun, 08 Mar 2026 18:50:21 +0000
Message-ID: <497731.rc2902259095@nixpkgs.nixlore.dev>
In-Reply-To: <497731.rc2901676246@nixpkgs.nixlore.dev>
References: <497731@nixpkgs.nixlore.dev> <497731.rc2901676246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497731#discussion_r2902259095
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -155,8 +199,8 @@ let
>          (assertRange "CombinedChannels" 1 4294967295)
>          (assertInt "RxBufferSize")
>          (assertInt "TxBufferSize")
> -        (assertRange "ReceiveQueues" 1 4096)
> -        (assertRange "TransmitQueues" 1 4096)
> +        (assertRange "ReceiveQueues" 1 8184)

It might be a bug, or hardware-dependant and due to this them picking a safe maximum?

I don't know, I'd suggest to dig a bit in the commit messages and PRs.
