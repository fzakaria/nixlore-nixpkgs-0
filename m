From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: 0.21.1 -> 0.24.0
Date: Mon, 26 Jan 2026 13:44:51 +0000
Message-ID: <483973.c3799695605@nixpkgs.nixlore.dev>
In-Reply-To: <483973@nixpkgs.nixlore.dev>
References: <483973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483973#issuecomment-3799695605
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #483973

(base: `26191d85`, head: `61522dbf`)

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 483973 \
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
  --remote-gc-keep-days 1 \
  --dry-run
```
**Status**: 4/4 packages passed, 0 failed across 2 architectures

### x86_64-linux (local)

2 packages passed
| Package | Steps Built |
|---------|-------------|
| clipcat | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483973/x86_64-linux.clipcat.src.log), [cargoDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483973/x86_64-linux.clipcat.cargoDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483973/x86_64-linux.clipcat.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483973/x86_64-linux.nixpkgs-manual.package.log) |

### aarch64-linux (remote: jrestivo@100.104.74.94)

2 packages passed
| Package | Steps Built |
|---------|-------------|
| clipcat | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483973/aarch64-linux.clipcat.src.log), [cargoDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483973/aarch64-linux.clipcat.cargoDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483973/aarch64-linux.clipcat.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483973/aarch64-linux.nixpkgs-manual.package.log) |
