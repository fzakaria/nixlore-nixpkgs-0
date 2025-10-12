From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fstrim: enable Persistent and RandomizedDelaySec
Date: Sun, 12 Oct 2025 12:55:38 +0000
Message-ID: <448477.rc2423926802@nixpkgs.nixlore.dev>
In-Reply-To: <448477.rc2423453033@nixpkgs.nixlore.dev>
References: <448477@nixpkgs.nixlore.dev> <448477.rc2423453033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448477#discussion_r2423926802
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fstrim.nix b/nixos/modules/services/misc/fstrim.nix
> @@ -42,6 +42,10 @@ in
>  
>      systemd.timers.fstrim = {
>        timerConfig = {
> +        # https://github.com/util-linux/util-linux/blob/master/sys-utils/fstrim.timer

Yes, I didn't notice
