From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.59 -> 0.60
Date: Wed, 04 Feb 2026 09:19:03 +0000
Message-ID: <486798.c3846269640@nixpkgs.nixlore.dev>
In-Reply-To: <486798@nixpkgs.nixlore.dev>
References: <486798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486798#issuecomment-3846269640
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #486798

compared base commit `aa290c98` against head of PR commit `1e37efce`

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 486798 \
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
**Status**: 8/8 packages passed, 0 failed across 2 architectures
**Tests**: 3/6 passed, 3 failed

### x86_64-linux

Test Failures - 1 packages with failing tests
| Package | Failed Tests |
|---------|-------------|
| nixos-install-tools | [nixos-install-help](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/x86_64-linux.nixos-install-tools.test.nixos-install-help.log) |

4 packages passed (2 with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| navidrome | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/x86_64-linux.navidrome.src.log), [goModules](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/x86_64-linux.navidrome.goModules.log), [npmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/x86_64-linux.navidrome.npmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/x86_64-linux.navidrome.package.log) | [navidrome](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/x86_64-linux.navidrome.test.navidrome.log) |
| nixos-install-tools | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/x86_64-linux.nixos-install-tools.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/x86_64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/x86_64-linux.nixpkgs-manual.test.manpage-urls.log) |
| tests.nixos-functions.nixos-test | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/x86_64-linux.tests_nixos-functions_nixos-test.package.log) | - |

### aarch64-linux

Test Failures - 2 packages with failing tests
| Package | Failed Tests |
|---------|-------------|
| navidrome | [navidrome](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/aarch64-linux.navidrome.test.navidrome.log) |
| nixos-install-tools | [nixos-install-help](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/aarch64-linux.nixos-install-tools.test.nixos-install-help.log) |

4 packages passed (1 with tests)
| Package | Steps Built | Tests |
|---------|-------------|-------|
| navidrome | [src](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/aarch64-linux.navidrome.src.log), [goModules](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/aarch64-linux.navidrome.goModules.log), [npmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/aarch64-linux.navidrome.npmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/aarch64-linux.navidrome.package.log) | - |
| nixos-install-tools | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/aarch64-linux.nixos-install-tools.package.log) | - |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/aarch64-linux.nixpkgs-manual.package.log) | [manpage-urls](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/aarch64-linux.nixpkgs-manual.test.manpage-urls.log) |
| tests.nixos-functions.nixos-test | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/486798/aarch64-linux.tests_nixos-functions_nixos-test.package.log) | - |
