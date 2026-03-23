From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.diofant fix build; python3Packages.mpmath: 1.3.0 -> 1.4.1
Date: Mon, 23 Mar 2026 17:16:10 +0000
Message-ID: <502465.r3993290907@nixpkgs.nixlore.dev>
In-Reply-To: <502465@nixpkgs.nixlore.dev>
References: <502465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502465#pullrequestreview-3993290907
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpmath doesn't seem to be broken: https://hydra.nixos.org/eval/1823813?filter=mpmath&compare=1823806&full=

And the mpmath update appears to break sage, which is in `mpmath.passthru.tests`:
```
Checking runtime dependencies for sagemath_standard-10.7-cp313-cp313-linux_x86_64.whl
  - mpmath<1.4,>=1.1.0 not satisfied by version 1.4.1
```
