From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] heroic{,-unwrapped}: 2.18.1 -> 2.19.1, adopt
Date: Tue, 27 Jan 2026 13:21:41 +0000
Message-ID: <484137.c3805193712@nixpkgs.nixlore.dev>
In-Reply-To: <484137@nixpkgs.nixlore.dev>
References: <484137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484137#issuecomment-3805193712
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #484137

(base: `52ab78dd`, head: `4899cabb`)

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 484137 \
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

### x86_64-linux (local)

4 packages passed
| Package | Steps Built |
|---------|-------------|
| gogdl | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484137_1/x86_64-linux.gogdl.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484137_1/x86_64-linux.gogdl.package.log) |
| heroic | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484137_1/x86_64-linux.heroic.package.log) |
| heroic-unwrapped | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484137_1/x86_64-linux.heroic-unwrapped.src.log), [pnpmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484137_1/x86_64-linux.heroic-unwrapped.pnpmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484137_1/x86_64-linux.heroic-unwrapped.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484137_1/x86_64-linux.nixpkgs-manual.package.log) |

### aarch64-linux (remote: jrestivo@100.104.74.94)

2 packages passed
| Package | Steps Built |
|---------|-------------|
| gogdl | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484137_1/aarch64-linux.gogdl.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484137_1/aarch64-linux.gogdl.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484137_1/aarch64-linux.nixpkgs-manual.package.log) |
