From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.sing-box: use tun inbound for wireguard
Date: Sun, 01 Mar 2026 06:13:54 +0000
Message-ID: <495428.rc2868500457@nixpkgs.nixlore.dev>
In-Reply-To: <495428.patch.3601ad8920a5@nixpkgs.nixlore.dev>
References: <495428@nixpkgs.nixlore.dev> <495428.patch.3601ad8920a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495428#discussion_r2868500457
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
> @@ -527,7 +536,6 @@ in
>  
>      with subtest("tun"):
>        tun.wait_for_unit("sing-box.service")
> -      tun.wait_for_unit("sys-devices-virtual-net-${tunInbound.interface_name}.device")

These lines are removed as they are redundant and can cause failures in CI.
