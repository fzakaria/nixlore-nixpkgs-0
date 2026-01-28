From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 1.34.1 -> 1.34.3
Date: Wed, 28 Jan 2026 16:50:03 +0000
Message-ID: <484762.c3812486475@nixpkgs.nixlore.dev>
In-Reply-To: <484762@nixpkgs.nixlore.dev>
References: <484762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484762#issuecomment-3812486475
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #484762

compared base commit `2e04ce74` against head of PR commit `56b5e732`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 484762 \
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

### x86_64-linux

2 packages passed
| Package | Steps Built |
|---------|-------------|
| meilisearch | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484762/x86_64-linux.meilisearch.src.log), [cargoDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484762/x86_64-linux.meilisearch.cargoDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484762/x86_64-linux.meilisearch.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484762/x86_64-linux.nixpkgs-manual.package.log) |

### aarch64-linux

2 packages passed
| Package | Steps Built |
|---------|-------------|
| meilisearch | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484762/aarch64-linux.meilisearch.src.log), [cargoDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484762/aarch64-linux.meilisearch.cargoDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484762/aarch64-linux.meilisearch.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484762/aarch64-linux.nixpkgs-manual.package.log) |
