From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nordvpn fix nix update, 5.2.0 -> 5.3.0
Date: Sat, 05 Sep 2026 00:49:12 +0000
Message-ID: <549793.r5119047332@nixpkgs.nixlore.dev>
In-Reply-To: <549793@nixpkgs.nixlore.dev>
References: <549793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549793#pullrequestreview-5119047332
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux (NixOS 26.05 + KDE Plasma) without switching the host generation.

nix build --impure \
  'github:NixOS/nixpkgs/pull/549793/head#nordvpn' \
  --out-link ~/tmp/nordvpn-pr-549793/result

~/tmp/nordvpn-pr-549793/result/bin/nordvpn version
→ NordVPN Version 5.3.0

binaries: nordvpn, nordvpnd, nordvpn-gui, norduserd

Did not run a VM or live connect on the host (stays on 5.2.0). Package builds and reports 5.3.0 as expected.

Reviewed-by: novalkun <novalkun@users.noreply.github.com>
