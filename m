From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] banjorecomp: init at 1.0.1
Date: Sun, 25 Jan 2026 23:36:24 +0000
Message-ID: <483692.c3797405346@nixpkgs.nixlore.dev>
In-Reply-To: <483692@nixpkgs.nixlore.dev>
References: <483692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483692#issuecomment-3797405346
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #483692

(base: `ac8d05ea`, head: `ccc8609b`)

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 483692 \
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
**Status**: 6/7 packages passed, 1 failed across 2 architectures

### x86_64-linux (local)

Failed Packages (introduced by this PR) - 1 packages
| Package | Steps |
|---------|-------|
| banjorecomp | src (passed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/x86_64-linux.banjorecomp.src.log), package (failed): [log](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/x86_64-linux.banjorecomp.package.log) |

3 packages passed
| Package | Steps Built |
|---------|-------------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/x86_64-linux.nixpkgs-manual.package.log) |
| bk_rom_compressor | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/x86_64-linux.bk_rom_compressor.src.log), [cargoDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/x86_64-linux.bk_rom_compressor.cargoDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/x86_64-linux.bk_rom_compressor.package.log) |
| rarezip | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/x86_64-linux.rarezip.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/x86_64-linux.rarezip.package.log) |

### aarch64-linux (remote: jrestivo@100.104.74.94)

3 packages passed
| Package | Steps Built |
|---------|-------------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/aarch64-linux.nixpkgs-manual.package.log) |
| rarezip | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/aarch64-linux.rarezip.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/aarch64-linux.rarezip.package.log) |
| bk_rom_compressor | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/aarch64-linux.bk_rom_compressor.src.log), [cargoDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/aarch64-linux.bk_rom_compressor.cargoDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/483692_8/aarch64-linux.bk_rom_compressor.package.log) |
