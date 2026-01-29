From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: 0.2.9 -> 0.3.0
Date: Thu, 29 Jan 2026 15:43:01 +0000
Message-ID: <485067.c3818494159@nixpkgs.nixlore.dev>
In-Reply-To: <485067@nixpkgs.nixlore.dev>
References: <485067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485067#issuecomment-3818494159
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #485067

compared base commit `d704087d` against head of PR commit `79ca82af`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 485067 \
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
  --remote-gc-keep-days 1 \
  --dry-run
```
**Status**: 6/6 packages passed, 0 failed across 2 architectures
**Tests**: 4/4 passed

### x86_64-linux

3 packages passed (2 with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/x86_64-linux.nixpkgs-manual.package.log) | ✅ manpage-urls |
| vimPlugins.nvim-vtsls | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/x86_64-linux.vimPlugins_nvim-vtsls.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/x86_64-linux.vimPlugins_nvim-vtsls.package.log) | - |
| vtsls | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/x86_64-linux.vtsls.src.log), [pnpmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/x86_64-linux.vtsls.pnpmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/x86_64-linux.vtsls.package.log) | ✅ smoke |

### aarch64-linux

3 packages passed (2 with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/aarch64-linux.nixpkgs-manual.package.log) | manpage-urls |
| vimPlugins.nvim-vtsls | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/aarch64-linux.vimPlugins_nvim-vtsls.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/aarch64-linux.vimPlugins_nvim-vtsls.package.log) | - |
| vtsls | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/aarch64-linux.vtsls.src.log), [pnpmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/aarch64-linux.vtsls.pnpmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/485067/aarch64-linux.vtsls.package.log) | smoke |
