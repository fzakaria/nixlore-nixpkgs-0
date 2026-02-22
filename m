From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastdds: init at 3.4.2
Date: Sun, 22 Feb 2026 14:13:19 +0000
Message-ID: <492936.c3941023050@nixpkgs.nixlore.dev>
In-Reply-To: <492936@nixpkgs.nixlore.dev>
References: <492936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492936#issuecomment-3941023050
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #492936

compared base commit `91f8e67f` against head of PR commit `7615df86`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 492936 \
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
**Tests**: 1/2 passed, 1 failed

### x86_64-linux

Test Failures - 1 packages with failing tests
| Package | Failed Tests |
|---------|-------------|
| nixpkgs-manual | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/492936/x86_64-linux.nixpkgs-manual.test.manpage-urls.log) |

2 packages passed
| Package | Steps Built | Tests |
|---------|-------------|-------|
| fastdds | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/492936/x86_64-linux.fastdds.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/492936/x86_64-linux.fastdds.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/492936/x86_64-linux.nixpkgs-manual.package.log) | - |

### aarch64-linux

2 packages passed (1 with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| fastdds | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/492936/aarch64-linux.fastdds.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/492936/aarch64-linux.fastdds.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/492936/aarch64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/492936/aarch64-linux.nixpkgs-manual.test.manpage-urls.log) |
