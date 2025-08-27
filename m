From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 139.0.7258.138 -> 139.0.7258.154
Date: Wed, 27 Aug 2025 13:55:10 +0000
Message-ID: <437332.r3159914652@nixpkgs.nixlore.dev>
In-Reply-To: <437332@nixpkgs.nixlore.dev>
References: <437332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437332#pullrequestreview-3159914652
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A chromedriver -A nixosTests.chromium --system aarch64-linux
/nix/store/np7b6dabmwicivl1qz5yfybgvk0k5k91-chromedriver-unwrapped-139.0.7258.154
/nix/store/4szzwvx1z6css2bx6x45hwwdmz0sxgz9-vm-test-run-chromium-stable

# nix-build -A nixosTests.chromium
/nix/store/j9jj2j7v40si2vnwcs5a837lwnz73dsi-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437332 --skip-package sharedown`
Commit: `abefda7c06ba1fe55c691f6c4b6402cacf46837f`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :white_check_mark: 23 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- decktape
- fast-cli
- flaresolverr
- google-lighthouse
- gotenberg
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- puppeteer-cli
- selendroid
- selenium-server-standalone
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- vhs
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
