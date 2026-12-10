From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix-remote-build: fix broken eval
Date: Thu, 10 Dec 2026 09:43:08 +0000
Message-ID: <597618.r6277306574@nixpkgs.nixlore.dev>
In-Reply-To: <597618@nixpkgs.nixlore.dev>
References: <597618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597618#pullrequestreview-6277306574
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This patch was required to make my nixosConfiguration build using `lix.buildMachines`, without it I ran in to:

```
       error: A definition for option `nix.settings.builders' is not of type `Nix config atom (null, bool, int, float, str, path or package) or list of (Nix config atom (null, bool, int, float, str, path or package))'. TypeError: The option `nix.settings.builders` is neither a value of type `Nix config atom (null, bool, int, float, str, path or package)` nor `list of (Nix config atom (null, bool, int, float, str, path or package))`, Definition values:
       - In `/nix/store/rf2nkc2g78frvz5r9y0rp2aa3bdgxcvq-nixpkgs-nixos-stable/nixos/modules/config/lix-remote-build.nix': "@/nix/store/q8b860g2089ad46i8xz5crdk99rlbw7i-machines.toml"
       - In `/nix/store/rf2nkc2g78frvz5r9y0rp2aa3bdgxcvq-nixpkgs-nixos-stable/nixos/modules/config/nix-remote-build.nix': null
```

Reviewed-by: tetov <tetov@users.noreply.github.com>
