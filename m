From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] heroic{,-unwrapped}: 2.18.1 -> 2.19.1, adopt
Date: Thu, 29 Jan 2026 19:22:21 +0000
Message-ID: <485082.c3819791177@nixpkgs.nixlore.dev>
In-Reply-To: <485082@nixpkgs.nixlore.dev>
References: <485082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485082#issuecomment-3819791177
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #485082

compared base commit `a458f9da` against head of PR commit `ea6bdb09`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 485082 \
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
  --remote-gc-threshold 180G \
  --remote-gc-keep-days 1
```
**Status**: 6/6 packages passed, 0 failed across 2 architectures
**Tests**: 2/2 passed

### x86_64-linux

4 packages passed (1 with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| gogdl | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/x86_64-linux.gogdl.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/x86_64-linux.gogdl.package.log) | - |
| heroic | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/x86_64-linux.heroic.package.log) | - |
| heroic-unwrapped | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/x86_64-linux.heroic-unwrapped.src.log), [pnpmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/x86_64-linux.heroic-unwrapped.pnpmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/x86_64-linux.heroic-unwrapped.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/x86_64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/x86_64-linux.nixpkgs-manual.test.manpage-urls.log) |

### aarch64-linux

2 packages passed (1 with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| gogdl | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/aarch64-linux.gogdl.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/aarch64-linux.gogdl.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/aarch64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485082_1/aarch64-linux.nixpkgs-manual.test.manpage-urls.log) |
