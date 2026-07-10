From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] {,ungoogled-}chromium,chromedriver: 150.0.7871.100 -> 150.0.7871.114
Date: Fri, 10 Jul 2026 17:07:45 +0000
Message-ID: <540136.r4673462550@nixpkgs.nixlore.dev>
In-Reply-To: <540136@nixpkgs.nixlore.dev>
References: <540136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540136#pullrequestreview-4673462550
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/m7yl0v3f3ggjmmhvd1vs678caikp6sbm-vm-test-run-chromium-stable
/nix/store/1w6qz9z2fc66hqf2kmw7xnqwcjlddwhi-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540136 --skip-package sitespeed-io`
Commit: `e6a7921c8b4096c88828454bb6dbb8b5e71e3d0e`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- decktape
- flaresolverr
- google-lighthouse
- gotenberg
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- puppeteer-cli
- repath-studio
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- undetected-chromedriver
- ungoogled-chromium
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
