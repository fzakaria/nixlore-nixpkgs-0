From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] {,ungoogled-}chromium,chromedriver: 149.0.7827.196 -> 149.0.7827.200
Date: Sat, 27 Jun 2026 10:43:31 +0000
Message-ID: <535823.r4584986310@nixpkgs.nixlore.dev>
In-Reply-To: <535823@nixpkgs.nixlore.dev>
References: <535823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535823#pullrequestreview-4584986310
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/8zb2adzigcdv3cp25mr6g7ab796f3hwn-vm-test-run-chromium-stable
/nix/store/ic9yjbxjax1gah3qs41h6cd28gxqi2aj-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535823 --skip-package sharedown`
Commit: `5361550f002f75096b3aae875e845a67b47e6a08`

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- decktape
- fast-cli (nodePackages.fast-cli)
- flaresolverr
- google-lighthouse
- gotenberg
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- nodePackages_latest.fast-cli
- percollate
- puppeteer-cli
- selendroid
- selenium-server-standalone
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- ungoogled-chromium
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
