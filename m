From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Mon, 22 Sep 2025 20:25:49 +0000
Message-ID: <440681.r3255077084@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#pullrequestreview-3255077084
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The cross build to riscv64 is fixed, thanks!
```
% nix-build . -A pkgsCross.riscv64.nixVersions.stable
/nix/store/qazd6knqxv2a0d5gz76m56y5gs3yzcq4-nix-riscv64-unknown-linux-gnu-2.31.2
```

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
