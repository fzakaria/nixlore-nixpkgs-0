From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unitree-sdk2: init at 2.0.2
Date: Mon, 23 Feb 2026 22:45:28 +0000
Message-ID: <489337.c3947762832@nixpkgs.nixlore.dev>
In-Reply-To: <489337@nixpkgs.nixlore.dev>
References: <489337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489337#issuecomment-3947762832
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #489337

compared base commit `0dd2c4bf` against head of PR commit `34d3c619`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 489337 \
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
**Tests**: 0/2 passed, 2 failed

### x86_64-linux

Test Failures - 1 packages with failing tests
| Package | Failed Tests |
|---------|-------------|
| nixpkgs-manual | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/489337/x86_64-linux.nixpkgs-manual.test.manpage-urls.log) |

2 packages passed
| Package | Steps Built | Tests |
|---------|-------------|-------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/489337/x86_64-linux.nixpkgs-manual.package.log) | - |
| unitree-sdk2 | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/489337/x86_64-linux.unitree-sdk2.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/489337/x86_64-linux.unitree-sdk2.package.log) | - |

### aarch64-linux

Test Failures - 1 packages with failing tests
| Package | Failed Tests |
|---------|-------------|
| nixpkgs-manual | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/489337/aarch64-linux.nixpkgs-manual.test.manpage-urls.log) |

2 packages passed
| Package | Steps Built | Tests |
|---------|-------------|-------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/489337/aarch64-linux.nixpkgs-manual.package.log) | - |
| unitree-sdk2 | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/489337/aarch64-linux.unitree-sdk2.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/489337/aarch64-linux.unitree-sdk2.package.log) | - |
