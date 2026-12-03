From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] {ungoogled-,}chromium,chromedriver: 158.0.8127.88 -> 158.0.8127.107
Date: Thu, 03 Dec 2026 00:01:07 +0000
Message-ID: <596753.r6161275164@nixpkgs.nixlore.dev>
In-Reply-To: <596753@nixpkgs.nixlore.dev>
References: <596753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596753#pullrequestreview-6161275164
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/5s4c1ahpp6916k0rwphr61yvkjjbff97-vm-test-run-chromium-stable
/nix/store/40ylhsqqihs0bajj92ny7bma0ir1ifq8-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596753`
Commit: `c1a07d3f00a6d2c0b9ab0171b10ad9659bfe6e34`

---
### `x86_64-linux`

  ✅ 25 packages built:

- chromedriver
- chromium
- decktape
- grafana-kiosk
- html2pdf
- mermaid-cli
- google-lighthouse
- aws-azure-login
- puppeteer-cli
- percollate
- mermaid-filter
- selendroid
- authentik
- selenium-server-standalone
- flaresolverr
- undetected-chromedriver
- single-file-cli
- vhs
- gotenberg
- wayback
- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf
- repath-studio
- sitespeed-io
- sharedown

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
