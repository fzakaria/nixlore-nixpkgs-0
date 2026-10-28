From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] {ungoogled-,}chromium,chromedriver: 156.0.8078.47 -> 156.0.8078.73
Date: Wed, 28 Oct 2026 14:21:44 +0000
Message-ID: <579896.r5684187526@nixpkgs.nixlore.dev>
In-Reply-To: <579896@nixpkgs.nixlore.dev>
References: <579896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579896#pullrequestreview-5684187526
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/2anyzm0gsd603zw309r25l0138rzwlsq-vm-test-run-chromium-stable
/nix/store/bnwifvmqiwix6rrq1jqr0051aw9b5wl3-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579896 --skip-package repath-studio --skip-package sharedown --skip-package sitespeed-io`
Commit: `29e0176f8d165e95227702a5c4b0ca3b49d99c0b`

---
### `x86_64-linux`

  ✅ 22 packages built:

- chromedriver
- chromium
- aws-azure-login
- google-lighthouse
- decktape
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- puppeteer-cli
- selendroid
- selenium-server-standalone
- single-file-cli
- undetected-chromedriver
- ungoogled-chromium
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback
- gotenberg
- flaresolverr
- authentik

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
