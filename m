From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add missing linkConfig options to type checker
Date: Mon, 23 Mar 2026 23:52:50 +0000
Message-ID: <497731.rc2978246882@nixpkgs.nixlore.dev>
In-Reply-To: <497731.rc2901676246@nixpkgs.nixlore.dev>
References: <497731@nixpkgs.nixlore.dev> <497731.rc2901676246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497731#discussion_r2978246882
X-GitHub-Login: waltmck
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

For tracking: https://github.com/systemd/systemd/pull/41289
