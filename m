From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/chrony: add makestep and dispatcherScript option, use pool option for pool server
Date: Sun, 08 Feb 2026 01:52:13 +0000
Message-ID: <482959.rc2778372620@nixpkgs.nixlore.dev>
In-Reply-To: <482959.patch.a40f80e47fa7@nixpkgs.nixlore.dev>
References: <482959@nixpkgs.nixlore.dev> <482959.patch.a40f80e47fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482959#discussion_r2778372620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -134,7 +155,7 @@ in
>        initstepslew = {
>          enabled = lib.mkOption {
>            type = lib.types.bool;
> -          default = true;
> +          default = false;
>            description = ''
>              Allow chronyd to make a rapid measurement of the system clock error

We should not the deprecation in the description.
