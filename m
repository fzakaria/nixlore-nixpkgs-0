From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chromium,chromedriver: 143.0.7499.169 -> 143.0.7499.192
Date: Thu, 08 Jan 2026 04:48:08 +0000
Message-ID: <477580.r3637637974@nixpkgs.nixlore.dev>
In-Reply-To: <477580@nixpkgs.nixlore.dev>
References: <477580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477580#pullrequestreview-3637637974
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```shellSession
$ nix-build -A nixosTests.chromium
/nix/store/3d7fgna603r0126h1dj63aswlln1bp0h-vm-test-run-chromium-stable
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477580`
Commit: `cbc7a734190f839c0a0885d8e5cab45b85f6f69c`

---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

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
- vhs
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
