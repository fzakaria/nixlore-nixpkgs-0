From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic{,-unwrapped}: adopt, bump to electron_39
Date: Mon, 26 Jan 2026 14:49:13 +0000
Message-ID: <484034.c3799982562@nixpkgs.nixlore.dev>
In-Reply-To: <484034@nixpkgs.nixlore.dev>
References: <484034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484034#issuecomment-3799982562
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Full Evaluation Results for PR #484034

(base: `52ab78dd`, head: `06bd07b5`)

Command
```bash
target/release/srcbot verify \
  --full-eval \
  --prs 484034 \
  --nixpkgs /home/jrestivo/dev/nixpkgs \
  --build-jobs 4 \
  --eval-workers 1 \
  --false-positive \
  --verify-full-drvs \
  --save-location /srv/srcbot \
  --log-base-url https://nixos-arm.tail5ca7.ts.net/srcbot-srv/
```
**Status**: 3/3 packages passed, 0 failed

3 packages passed
| Package | Steps Built |
|---------|-------------|
| heroic | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484034/x86_64-linux.heroic.package.log) |
| heroic-unwrapped | [pnpmDeps](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484034/x86_64-linux.heroic-unwrapped.pnpmDeps.log), [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484034/x86_64-linux.heroic-unwrapped.package.log) |
| nixpkgs-manual | [package](https://nixos-arm.tail5ca7.ts.net/srcbot-srv//logs/484034/x86_64-linux.nixpkgs-manual.package.log) |
