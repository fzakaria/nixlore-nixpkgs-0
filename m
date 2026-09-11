From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: allow virtual network DHCP requests
Date: Fri, 11 Sep 2026 17:07:41 +0000
Message-ID: <498177.rc3991588445@nixpkgs.nixlore.dev>
In-Reply-To: <498177.patch.4cff0e1b267c@nixpkgs.nixlore.dev>
References: <498177@nixpkgs.nixlore.dev> <498177.patch.4cff0e1b267c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498177#discussion_r3991588445
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix

Should be able to drop these 2 workarounds now too:

https://github.com/NixOS/nixpkgs/blob/7a14922897bb1adb8f458a917d33ec9e1ca5ae18/nixos/tests/systemd-machinectl.nix#L24-L27

https://github.com/NixOS/nixpkgs/blob/7a14922897bb1adb8f458a917d33ec9e1ca5ae18/nixos/tests/systemd-machinectl.nix#L50-L53
