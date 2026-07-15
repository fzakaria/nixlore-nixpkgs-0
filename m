From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskreen: 2.0.4 -> 3.2.16
Date: Wed, 15 Jul 2026 03:26:56 +0000
Message-ID: <542033.c4976565994@nixpkgs.nixlore.dev>
In-Reply-To: <542033@nixpkgs.nixlore.dev>
References: <542033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542033#issuecomment-4976565994
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #542033

compared base commit `07fa19ba` against head of PR commit `a1f1ce91`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 542033 \
  --aggressively-check-fods true \
  --nixpkgs /home/jrestivo/dev/nixpkgs \
  --remote-builder jrestivo@100.104.74.94 \
  --remote-system aarch64-linux \
  --remote-build-jobs 2 \
  --build-jobs 2 \
  --eval-workers 1 \
  --false-positive \
  --verify-full-drvs \
  --save-location /srv/srcbot \
  --log-base-url https://nixos-arm.tail5ca7.ts.net/srcbot-srv/ \
  --remote-gc-threshold 100G \
  --remote-gc-keep-days 1
```
**Status**: 1/2 packages passed, 1 failed (1 pre-existing) across 2 architectures

### x86_64-linux

1 packages passed
| Package | Steps Built | Tests |
|---------|-------------|-------|
| deskreen | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/542033/x86_64-linux.deskreen.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/542033/x86_64-linux.deskreen.package.log) | - |

### aarch64-linux

Pre-existing Failures (false positives) - 1 packages
These packages also fail on the base branch (`07fa19ba`).

| Package | Steps |
|---------|-------|
| deskreen | src (failed): [before](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/542033/aarch64-linux.deskreen.src.base-07fa19ba.log), [after](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/542033/aarch64-linux.deskreen.src.log) · package (failed): [before](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/542033/aarch64-linux.deskreen.package.base-07fa19ba.log), [after](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/542033/aarch64-linux.deskreen.package.log) |
