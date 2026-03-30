From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 2.4.3 -> 2.4.4
Date: Mon, 30 Mar 2026 02:06:12 +0000
Message-ID: <504855.c4151672435@nixpkgs.nixlore.dev>
In-Reply-To: <504855@nixpkgs.nixlore.dev>
References: <504855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504855#issuecomment-4151672435
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are `python3Packages.numpy.passthru.tests.sage` reliable? I'm seeing the following and wondering if it is worth digging through:

```
> sage -t --long --warn-long 30.0 --random-seed=231876674676512490934697596179256966175 /nix/store/7y5n08d9fr27p42vqigxkf3r8a5xwq89-sage-src-10.7/src/sage/rings/polynomial/plural.pyx  # SignalError in doctesting framework
> sage -t --long --warn-long 30.0 --random-seed=231876674676512490934697596179256966175 /nix/store/7y5n08d9fr27p42vqigxkf3r8a5xwq89-sage-src-10.7/src/sage/schemes/elliptic_curves/gp_simon.py  # 1 doctest failed
```
