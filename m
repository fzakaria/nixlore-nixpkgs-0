From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-dawn: init at v20260624.223603
Date: Mon, 26 Jan 2026 02:59:16 +0000
Message-ID: <483788.c3797705552@nixpkgs.nixlore.dev>
In-Reply-To: <483788@nixpkgs.nixlore.dev>
References: <483788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483788#issuecomment-3797705552
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #483788

(base: `9553a83c`, head: `853a6db3`)

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 483788 \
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

### x86_64-linux

2 packages passed
| Package | Steps Built |
|---------|-------------|
| google-dawn | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483788_5/x86_64-linux.google-dawn.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483788_5/x86_64-linux.google-dawn.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483788_5/x86_64-linux.nixpkgs-manual.package.log) |

### aarch64-linux

2 packages passed
| Package | Steps Built |
|---------|-------------|
| google-dawn | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483788_5/aarch64-linux.google-dawn.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483788_5/aarch64-linux.google-dawn.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483788_5/aarch64-linux.nixpkgs-manual.package.log) |
