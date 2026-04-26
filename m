From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetooth: add "auto" option to powerOnBoot for persisting power state
Date: Sun, 26 Apr 2026 09:54:42 +0000
Message-ID: <506168.rc3143303060@nixpkgs.nixlore.dev>
In-Reply-To: <506168.patch.dc803177bcb6@nixpkgs.nixlore.dev>
References: <506168@nixpkgs.nixlore.dev> <506168.patch.dc803177bcb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168#discussion_r3143303060
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bluetooth.nix b/nixos/tests/bluetooth.nix
> @@ -0,0 +1,57 @@
> +{ lib, ... }:
> +{
> +  name = "bluetooth";
> +  meta.maintainers = with lib.maintainers; [ peterhoeg ];

Why are you adding peterhoeg and not yourself?
