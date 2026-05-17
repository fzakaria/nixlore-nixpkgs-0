From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] Backport amneziawg kernel module
Date: Sun, 17 May 2026 23:54:30 +0000
Message-ID: <511677.r4306487283@nixpkgs.nixlore.dev>
In-Reply-To: <511677@nixpkgs.nixlore.dev>
References: <511677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511677#pullrequestreview-4306487283
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Tests passed:
- nix build --no-link -L "...#linuxPackages.amneziawg"
- nix build --no-link -L "...#linuxPackages_latest.amneziawg"
- nix build --no-link -L "...#legacyPackages.x86_64-linux.nixosTests.wireguard.wireguard-amneziawg-linux-6_12"
- nix build --no-link -L "...#legacyPackages.x86_64-linux.nixosTests.wireguard.wireguard-amneziawg-linux-latest"

Reviewed-by: AveryanAlex <AveryanAlex@users.noreply.github.com>
