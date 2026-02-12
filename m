From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: support aarch64-linux, aarch64-darwin
Date: Thu, 12 Feb 2026 12:25:55 +0000
Message-ID: <478061.c3890657805@nixpkgs.nixlore.dev>
In-Reply-To: <478061@nixpkgs.nixlore.dev>
References: <478061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478061#issuecomment-3890657805
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478061`
Commit: [`6d371ce1d206014613234030f0ec0b21fa41460a`](https://github.com/NixOS/nixpkgs/commit/6d371ce1d206014613234030f0ec0b21fa41460a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d371ce1d206014613234030f0ec0b21fa41460a..pull/478061/head))
Merge: [`81d9fcd7ce4f0ad417c3fb5457dbde988c51d9a1`](https://github.com/NixOS/nixpkgs/commit/81d9fcd7ce4f0ad417c3fb5457dbde988c51d9a1)

Logs: https://github.com/ilkecan/nixpkgs-review-gha/actions/runs/21943598455

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- xyce-parallel
- xyce-parallel.doc

  :white_check_mark: 2 packages built:

- xyce
- xyce.doc

---

Error logs: `aarch64-darwin`

xyce-parallel
<pre>YLIN/ylin-2port-sparam...........................................passed[sh]      (Time:   0s =   1.35cs +   0vs)
YLIN/ylin-2port-yparam-db........................................passed[sh]      (Time:   1s =   1.15cs +   0vs)
YLIN/ylin-2port-yparam-freqMult..................................passed[sh]      (Time:   3s =   5.03cs +   0vs)
YLIN/ylin-2port-yparam-ma........................................passed[sh]      (Time:   1s =   1.23cs +   0vs)
YLIN/ylin-2port-yparam-matrixFormat..............................passed[sh]      (Time:   2s =   3.50cs +   0vs)
YLIN/ylin-2port-yparam-ts1.......................................passed[sh]      (Time:   1s =   1.30cs +   0vs)
YLIN/ylin-2port-yparam...........................................passed[sh]      (Time:   1s =   1.00cs +   0vs)
YLIN/ylin-2port-zparam...........................................passed[sh]      (Time:   1s =   1.40cs +   0vs)
YLIN/ylin-5port-yparam...........................................passed[sh]      (Time:   2s =   3.66cs +   0vs)
YLIN/ISC_FD/Eiger1-1port-nonlinear...............................passed[sh]      (Time:   1s =   1.55cs +   0vs)
YLIN/ISC_FD/Eiger2-1port-linear..................................passed[sh]      (Time:   1s =   3.86cs +   0vs)
YLIN/ISC_FD/Eiger7-2port-nonlinear-ts1...........................passed[sh]      (Time:   1s =   1.50cs +   0vs)
YLIN/ISC_FD/Eiger7-2port-nonlinear...............................passed[sh]      (Time:   1s =   1.67cs +   0vs)
YLIN/ISC_FD/opAmpWithFDIsc.......................................passed[sh]      (Time:   1s =   0.77cs +   0vs)
YLIN/ISC_FD/test5................................................passed[sh]      (Time:   0s =   0.78cs +   0vs)
YLIN/ISC_TD/ErrorMessageTest.....................................passed[sh]      (Time:   2s =   1.37cs +   0vs)
YLIN/ISC_TD/opAmpWithTDIsc.......................................passed[sh]      (Time:   0s =   0.94cs +   0vs)
All Test runs complete - Warning 1 Tests FAILED
                                 5 Tests EXITED WITH ERROR
Total testing time:  63.6m (wall),  5044s (user),   416s (system)</pre>
