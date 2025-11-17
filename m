From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot stuck due to AMDGPU memory leak after NixOS bump
Date: Mon, 17 Nov 2025 11:44:06 +0000
Message-ID: <462516.c3541371526@nixpkgs.nixlore.dev>
In-Reply-To: <462516@nixpkgs.nixlore.dev>
References: <462516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462516#issuecomment-3541371526
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 50a96edd8d0db6cc8db57dab6bb6d6ee1f3dc49a (`nixos-unstable`), everything works.

Diff from there to the non-working system:
```
[msanft@bastion:/nix/var/nix/profiles]$ nvd diff system-32-link system-40-link
<<< system-32-link
>>> system-40-link
Version changes:
[D.]  #1  nixos-system-bastion  25.11.20251116.85a6c4a -> 25.11.20251116.50a96ed
Removed packages:
[R.]  #1  wait-for-nvidia-devices  <none>
Closure size: 1866 -> 1865 (30 paths added, 31 paths removed, delta -1, disk usage -1.4KiB).
```
