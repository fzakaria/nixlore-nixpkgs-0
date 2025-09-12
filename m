From: "alexandre-hallaine" <alexandre-hallaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Fri, 12 Sep 2025 19:39:20 +0000
Message-ID: <438765.c3286601643@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3286601643
X-GitHub-Login: alexandre-hallaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do a `sudo nix-channel --update` or `nix flake update`

you need to be on:
```bash
[alexandre@nixos:~]$ uname -rv
6.12.46 #1-NixOS SMP PREEMPT_DYNAMIC Tue Sep  9 16:58:27 UTC 2025
```
before removing the the tailscale override

https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3275054516
