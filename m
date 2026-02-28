From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 4.0.3 -> 4.0.4
Date: Sat, 28 Feb 2026 14:17:44 +0000
Message-ID: <495190.c3977226812@nixpkgs.nixlore.dev>
In-Reply-To: <495190@nixpkgs.nixlore.dev>
References: <495190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495190#issuecomment-3977226812
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #495190

compared base commit `7fe86dc9` against head of PR commit `e9841096`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 495190 \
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
**Status**: 4/4 packages passed, 0 failed across 2 architectures
**Tests**: 2/2 passed

### x86_64-linux

2 packages passed (1 with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| bear | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/495190/x86_64-linux.bear.src.log), [cargoDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/495190/x86_64-linux.bear.cargoDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/495190/x86_64-linux.bear.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/495190/x86_64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/495190/x86_64-linux.nixpkgs-manual.test.manpage-urls.log) |

### aarch64-linux

2 packages passed (1 with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| bear | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/495190/aarch64-linux.bear.src.log), [cargoDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/495190/aarch64-linux.bear.cargoDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/495190/aarch64-linux.bear.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/495190/aarch64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/495190/aarch64-linux.nixpkgs-manual.test.manpage-urls.log) |
