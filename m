From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/envfs: enabling envfs causes systemd boot failure if impermanence is also enabled
Date: Sun, 01 Mar 2026 04:09:22 +0000
Message-ID: <462556.c3979049464@nixpkgs.nixlore.dev>
In-Reply-To: <462556@nixpkgs.nixlore.dev>
References: <462556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462556#issuecomment-3979049464
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not using impermanence. Does the issue also occur with https://github.com/nix-community/preservation

preservation and envfs can be used together without any issues.

BTW, envfs seems to conflict with `${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-base.nix`. (However, I don't think almost anyone would use both at the same time.)
