From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aonsoku: 0.9.1 -> 0.10.2
Date: Sun, 08 Feb 2026 06:02:45 +0000
Message-ID: <473896.c3866243507@nixpkgs.nixlore.dev>
In-Reply-To: <473896@nixpkgs.nixlore.dev>
References: <473896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473896#issuecomment-3866243507
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin builds fail because the pnpm deps are different and the hash for them are different:

```
[1](https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/21793040664/job/62875887345#step:6:592)
aonsoku-pnpm-deps> fixupPhase completed in 44 seconds
error: hash mismatch in fixed-output derivation '/nix/store/7x9gf0qmdzfjpv5wd4l468k8ii99kp71-aonsoku-pnpm-deps.drv':
         specified: sha256-N17Quh0YECJ5eyumq8y/8GFcbLSV2mLxFxT2WKKzWTo=
            got:    sha256-ILZ9pAwHVch9R2S88wgia/zD6g+7rlOsSL/op8k1eHw=
```
