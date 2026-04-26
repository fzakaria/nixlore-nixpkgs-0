From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/sysctl: Setting vm.mmap_rnd_bits fails on Raspberry Pi 4
Date: Sun, 26 Apr 2026 18:33:46 +0000
Message-ID: <513512.c4322711415@nixpkgs.nixlore.dev>
In-Reply-To: <513512@nixpkgs.nixlore.dev>
References: <513512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513512#issuecomment-4322711415
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that this config option fixes the particular issue for me but not the underlying issue with NixOS's config.
```nix
boot.kernel.sysctl."vm.mmap_rnd_bits" = 24;
```
