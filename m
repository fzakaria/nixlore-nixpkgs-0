From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.60.0 -> 0.60.3
Date: Sun, 08 Feb 2026 08:55:04 +0000
Message-ID: <488091.c3866557847@nixpkgs.nixlore.dev>
In-Reply-To: <488091@nixpkgs.nixlore.dev>
References: <488091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488091#issuecomment-3866557847
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #488091

compared base commit `6ea241d9` against head of PR commit `451a7d74`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 488091 \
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
**Tests**: 3/4 passed, 1 failed

### x86_64-linux

2 packages passed (all with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| navidrome | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/x86_64-linux.navidrome.src.log), [goModules](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/x86_64-linux.navidrome.goModules.log), [npmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/x86_64-linux.navidrome.npmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/x86_64-linux.navidrome.package.log) | [navidrome](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/x86_64-linux.navidrome.test.navidrome.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/x86_64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/x86_64-linux.nixpkgs-manual.test.manpage-urls.log) |

### aarch64-linux

Test Failures - 1 packages with failing tests
| Package | Failed Tests |
|---------|-------------|
| navidrome | [navidrome](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/aarch64-linux.navidrome.test.navidrome.log) |

2 packages passed (all with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| navidrome | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/aarch64-linux.navidrome.src.log), [goModules](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/aarch64-linux.navidrome.goModules.log), [npmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/aarch64-linux.navidrome.npmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/aarch64-linux.navidrome.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/aarch64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/488091_1/aarch64-linux.nixpkgs-manual.test.manpage-urls.log) |
