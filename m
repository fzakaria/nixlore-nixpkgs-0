From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] chromium,chromedriver: 158.0.8127.107 -> 159.0.8154.58
Date: Thu, 10 Dec 2026 01:00:19 +0000
Message-ID: <599647.r6272008292@nixpkgs.nixlore.dev>
In-Reply-To: <599647@nixpkgs.nixlore.dev>
References: <599647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599647#pullrequestreview-6272008292
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Note: Same rationale for no `aarch64-linux` build as in https://github.com/NixOS/nixpkgs/pull/599648#pullrequestreview-6267527343

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599647 --tests --additional-package nixosTests.chromium`
Commit: `f713d0e0a50f5db91e83a701480e49a25f063fbf`

---
### `x86_64-linux`

  ✅ 7 tests built:

- chromedriver.tests.version
- aws-azure-login.tests.aws-azure-login
- undetected-chromedriver.tests.version
- repath-studio.tests.repath-studio
- gotenberg.tests.gotenberg
- flaresolverr.tests.smoke-test
- nixosTests.chromium

  ✅ 23 packages built:

- chromedriver
- wayback
- vhs
- puppeteer-cli
- selenium-server-standalone
- repath-studio
- chromium
- percollate
- decktape
- selendroid
- grafana-kiosk
- mermaid-cli
- aws-azure-login
- html2pdf
- google-lighthouse
- mermaid-filter
- single-file-cli
- undetected-chromedriver
- flaresolverr
- gotenberg
- authentik
- sharedown
- sitespeed-io

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
