From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chromium,chromedriver: 146.0.7680.80 -> 146.0.7680.153
Date: Thu, 19 Mar 2026 14:36:26 +0000
Message-ID: <501174.r3975621771@nixpkgs.nixlore.dev>
In-Reply-To: <501174@nixpkgs.nixlore.dev>
References: <501174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501174#pullrequestreview-3975621771
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```shellSession
$ nix-build -A nixosTests.chromium
/nix/store/wqd1jqvldl4cglgh4d9q2vvd5yls6rkq-vm-test-run-chromium-stable
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501174`
Commit: `b348a4b23dee6e2233d7243c1e1cb304d99f6af9`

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
