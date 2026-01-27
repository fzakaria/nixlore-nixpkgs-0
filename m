From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: 0.23.0 -> 0.25.2
Date: Tue, 27 Jan 2026 16:11:00 +0000
Message-ID: <484014.c3806089627@nixpkgs.nixlore.dev>
In-Reply-To: <484014@nixpkgs.nixlore.dev>
References: <484014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484014#issuecomment-3806089627
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #484014 (base: `c5296fdd`, head: `4e3cda28`)

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 484014 \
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

3 packages passed
| Package | Steps Built |
|---------|-------------|
| gemini-cli | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/x86_64-linux.gemini-cli.src.log), [npmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/x86_64-linux.gemini-cli.npmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/x86_64-linux.gemini-cli.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/x86_64-linux.nixpkgs-manual.package.log) |
| vscode-extensions.Google.gemini-cli-vscode-ide-companion | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/x86_64-linux.vscode-extensions_Google_gemini-cli-vscode-ide-companion.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/x86_64-linux.vscode-extensions_Google_gemini-cli-vscode-ide-companion.package.log) |

### aarch64-linux (remote: jrestivo@100.104.74.94)

3 packages passed
| Package | Steps Built |
|---------|-------------|
| gemini-cli | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/aarch64-linux.gemini-cli.src.log), [npmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/aarch64-linux.gemini-cli.npmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/aarch64-linux.gemini-cli.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/aarch64-linux.nixpkgs-manual.package.log) |
| vscode-extensions.Google.gemini-cli-vscode-ide-companion | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/aarch64-linux.vscode-extensions_Google_gemini-cli-vscode-ide-companion.src.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484014_1/aarch64-linux.vscode-extensions_Google_gemini-cli-vscode-ide-companion.package.log) |
