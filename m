From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-channel: move stale-channel warning to preSwitchChecks
Date: Wed, 03 Jun 2026 19:55:52 +0000
Message-ID: <527658.rc3351476579@nixpkgs.nixlore.dev>
In-Reply-To: <527658.patch.d0b9fc367207@nixpkgs.nixlore.dev>
References: <527658@nixpkgs.nixlore.dev> <527658.patch.d0b9fc367207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527658#discussion_r3351476579
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel/pre-switch-check.sh b/nixos/modules/config/nix-channel/pre-switch-check.sh
> @@ -1,4 +1,6 @@
> -# shellcheck shell=bash

is the pragma not needed anymore?
