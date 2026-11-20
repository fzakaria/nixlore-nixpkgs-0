From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nordvpn: check built-in kernel modules
Date: Fri, 20 Nov 2026 09:17:54 +0000
Message-ID: <586090.c7035506926@nixpkgs.nixlore.dev>
In-Reply-To: <586090@nixpkgs.nixlore.dev>
References: <586090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586090#issuecomment-7035506926
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No aarch64 machine here, only x86_64. The TCG run times out during boot, before the test script runs, so a retry will likely look the same. Evidence for the fix is the original Hydra log (`Module 'tun' is built in`) plus arm64 defconfig setting `CONFIG_TUN=y`.
