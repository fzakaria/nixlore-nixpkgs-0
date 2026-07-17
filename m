From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lmdb: 2.2.1 -> 2.3.0
Date: Fri, 17 Jul 2026 07:58:46 +0000
Message-ID: <542802.r4720560036@nixpkgs.nixlore.dev>
In-Reply-To: <542802@nixpkgs.nixlore.dev>
References: <542802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542802#pullrequestreview-4720560036
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- moonraker is failing due to paho-mqtt failing to build which present on hydra https://hydra.nixos.org/build/337731536
- macetorch is failing due to matspacy failing to build which is present on hydra https://hydra.nixos.org/build/337377462
- mmcv is failing due to skops failing to build which is present on hydra https://hydra.nixos.org/build/337501839
- mmengine is failing due to skops failing to build which is present on hydra https://hydra.nixos.org/build/337501838

No regression.

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
