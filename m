From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hifiscan: migrate to pyproject; use finalAttrs
Date: Thu, 11 Jun 2026 12:10:29 +0000
Message-ID: <530673.c4680367805@nixpkgs.nixlore.dev>
In-Reply-To: <530673@nixpkgs.nixlore.dev>
References: <530673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530673#issuecomment-4680367805
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
         For full logs, run:
           nix log /nix/store/bnr9niafj70cfvh32bcnp7vn2rbha7jf-qtwebengine-6.11.0.drv
  error: Cannot build '/nix/store/2jwmgvmr88x7yd8rsmxjcf0hjgnh8393-python3.13-pyqt6-6.11.0.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/04mf9jcajbyqmsrhbxjx7rhnw3w2zjb9-python3.13-pyqt6-6.11.0
           /nix/store/3j6m3v74p8f4qmkdjdd6sq88jnma47i2-python3.13-pyqt6-6.11.0-dist
           /nix/store/vwxwd6x143x087as4r5wnjpq8y997xgg-python3.13-pyqt6-6.11.0-dev
  error: Build failed due to failed dependency
  error: Cannot build '/nix/store/fry8vkdnsxn4mqripp3jnakl2n8j5534-python3.13-pyqtgraph-0.14.0.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/mpcga28kyqz80q9vkmywmnlzg6j9q2ck-python3.13-pyqtgraph-0.14.0
           /nix/store/rlw1bsxhm18n9pvi57jldq56yba5xwsk-python3.13-pyqtgraph-0.14.0-dist
  error: Build failed due to failed dependency
  error: Cannot build '/nix/store/b918481wxl0b664hpwik6z4fx4h1br22-hifiscan-1.5.2.drv'.
         Reason: 2 dependencies failed.
         Output paths:
           /nix/store/1ypiwwrac5mrkyci4w23dlx4lxn8g8dv-hifiscan-1.5.2
           /nix/store/ibd2ga45z65ax2rkr07h08nmbmlkmwf5-hifiscan-1.5.2-dist
  error: Build failed due to failed dependency
  error: Cannot build '/nix/store/8b6vpgcx5pml401pj29al93hr8hsnj0w-review-shell.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/8jijicdyq98bay8bmrgb2irf5qq00xqc-review-shell
  error: Build failed due to failed dependency
  1 package failed to build:
  hifiscan
```

The build failure is from pyqt6
