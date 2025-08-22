From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Fri, 22 Aug 2025 06:54:11 +0000
Message-ID: <435407.rc2292868113@nixpkgs.nixlore.dev>
In-Reply-To: <435407.patch.89526e117150@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev> <435407.patch.89526e117150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#discussion_r2292868113
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
> @@ -6,166 +6,58 @@
> [...]
> +      (rename "suspendKey" "HandleSuspendKey")
> +      (rename "suspendKeyLongPress" "HandleSuspendKeyLongPress")
> +      (rename "hibernateKey" "HandleHibernateKey")
> +      (rename "hibernateKeyLongPress" "HandleHibernateKeyLongPress")
> +      (rename "lidSwitch" "HandleLidSwitch")
> +      (rename "lidSwitchExternalPower" "HandleLidSwitchExternalPower")
> +      (rename "lidSwitchDocked" "HandleLidSwitchDocked")
> +    ];

Nit: We typically have the renames either at the top or (usually) at the bottom of a file. Having it in the middle feels weird, but it does not affect functionality, so this is a nit.
