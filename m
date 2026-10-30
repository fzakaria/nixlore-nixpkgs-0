From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] {ungoogled-,}chromium,chromedriver: 156.0.8078.73 -> 156.0.8078.79
Date: Fri, 30 Oct 2026 20:03:24 +0000
Message-ID: <581019.r5718024391@nixpkgs.nixlore.dev>
In-Reply-To: <581019@nixpkgs.nixlore.dev>
References: <581019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581019#pullrequestreview-5718024391
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/7811r7a6wr2k2ahg5jjm9jmi7agx10b5-vm-test-run-chromium-stable
/nix/store/vfv79v1inxyf7d6f2ka2vg4rxi0wy8fp-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581019`
Commit: `870e959744ae6adaca3d8161fdb62d0390d589e1`

---
### `x86_64-linux`

  ✅ 25 packages built:

- chromedriver
- chromium
- decktape
- flaresolverr
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- puppeteer-cli
- aws-azure-login
- google-lighthouse
- selendroid
- selenium-server-standalone
- single-file-cli
- repath-studio
- undetected-chromedriver
- ungoogled-chromium
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback
- authentik
- sitespeed-io
- gotenberg
- sharedown

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
