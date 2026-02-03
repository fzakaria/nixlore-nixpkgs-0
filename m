From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fastdds: init at 3.4.1
Date: Tue, 03 Feb 2026 00:34:31 +0000
Message-ID: <483187.c3838038341@nixpkgs.nixlore.dev>
In-Reply-To: <483187@nixpkgs.nixlore.dev>
References: <483187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483187#issuecomment-3838038341
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #483187

compared base commit `79faf5ae` against head of PR commit `15b91fd9`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 483187 \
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
| fastdds | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483187/x86_64-linux.fastdds.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483187/x86_64-linux.fastdds.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483187/x86_64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483187/x86_64-linux.nixpkgs-manual.test.manpage-urls.log) |

### aarch64-linux

2 packages passed (1 with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| fastdds | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483187/aarch64-linux.fastdds.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483187/aarch64-linux.fastdds.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483187/aarch64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483187/aarch64-linux.nixpkgs-manual.test.manpage-urls.log) |
