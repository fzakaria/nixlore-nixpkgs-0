From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] {,ungoogled-}chromium,chromedriver: 144.0.7559.132 -> 145.0.7632.45
Date: Thu, 12 Feb 2026 01:22:52 +0000
Message-ID: <489567.r3788290411@nixpkgs.nixlore.dev>
In-Reply-To: <489567@nixpkgs.nixlore.dev>
References: <489567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489567#pullrequestreview-3788290411
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/5klz3x8sz7ns7y2bsqdi45mknsc87w0x-vm-test-run-chromium-stable
/nix/store/yaazwl56i4zwyx4a452i00pxsgvbk1i2-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489567`
Commit: `1eb7b5afdb6d35c5d14ac597fc77d36ce3c419d3`

---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- decktape
- fast-cli (nodePackages.fast-cli)
- flaresolverr
- google-lighthouse
- gotenberg
- gotenberg.hyphen
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- nodePackages_latest.fast-cli
- percollate
- puppeteer-cli
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
