From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipperposition: init at 2.1-unstable-2024-02-08
Date: Sun, 25 Jan 2026 20:05:22 +0000
Message-ID: <476874.c3797163677@nixpkgs.nixlore.dev>
In-Reply-To: <476874@nixpkgs.nixlore.dev>
References: <476874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476874#issuecomment-3797163677
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #476874 (base: `2389884f`, head: `a8c1112b`)

Command
```bash
target/release/srcbot verify --full-eval --prs 476874 --nixpkgs /home/jrestivo/dev/nixpkgs --remote-builder jrestivo@100.104.74.94 --remote-system aarch64-linux --remote-build-jobs 2 --build-jobs 2 --eval-workers 1 --false-positive --verify-full-drvs --save-location /srv/srcbot --log-base-url https://nixos-arm.tail5ca7.ts.net/srcbot-srv/ --remote-gc-threshold 180G --remote-gc-keep-days 1
```
**Status**: 4/4 packages passed, 0 failed across 2 architectures

### x86_64-linux (local)

2 packages passed
| Package | Steps Built |
|---------|-------------|
| zipperposition | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/476874_6/x86_64-linux.zipperposition.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/476874_6/x86_64-linux.zipperposition.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/476874_6/x86_64-linux.nixpkgs-manual.package.log) |

### aarch64-linux (remote: jrestivo@100.104.74.94)

2 packages passed
| Package | Steps Built |
|---------|-------------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/476874_6/aarch64-linux.nixpkgs-manual.package.log) |
| zipperposition | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/476874_6/aarch64-linux.zipperposition.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/476874_6/aarch64-linux.zipperposition.package.log) |
