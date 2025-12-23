From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-rust: fix python version inconsistency
Date: Tue, 23 Dec 2025 03:05:11 +0000
Message-ID: <473299.c3684898614@nixpkgs.nixlore.dev>
In-Reply-To: <473299@nixpkgs.nixlore.dev>
References: <473299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473299#issuecomment-3684898614
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> pkgsCross.aarch64-multiplatform.buildPackages.targetPackages.python3
«derivation /nix/store/ppqzglhrycgyj5965kc5nrs350j00bhv-python3-aarch64-unknown-linux-gnu-3.13.9.drv»

nix-repl> pkgsCross.aarch64-multiplatform.buildPackages.python3Packages.python.pythonOnTargetForTarget
«derivation /nix/store/zzw607vas5hjvsrfw4xrl2p6ncksldka-python3-aarch64-unknown-linux-gnu-3.13.11.drv»
```

Should not break cross
