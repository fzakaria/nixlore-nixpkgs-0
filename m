From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: enable structuredAttrs for some dependencies
Date: Sun, 06 Dec 2026 22:37:16 +0000
Message-ID: <583105.r6213643651@nixpkgs.nixlore.dev>
In-Reply-To: <583105@nixpkgs.nixlore.dev>
References: <583105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583105#pullrequestreview-6213643651
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`gotenberg.tests` is [already broken on `master`](https://hydra.nixos.org/build/356360086), so no new breakages, as expected.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583105 --tests`
Commit: `a3aff5aaa3ebbb599118d660bfee49dd78a13e22`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- gotenberg.tests.gotenberg

  ✅ 6 tests built:

- chromedriver.tests.version
- undetected-chromedriver.tests.version
- ungoogled-chromium.tests.nixos
- chromium.tests.nixos
- flaresolverr.tests.smoke-test
- repath-studio.tests.repath-studio

  ✅ 28 packages built:

- undetected-chromedriver
- vhs
- chromedriver
- decktape
- wayback
- html2pdf
- selenium-server-standalone
- percollate
- electron_45
- mermaid-cli
- grafana-kiosk
- google-lighthouse
- chromium
- mermaid-filter
- vscode-extensions.yzane.markdown-pdf
- puppeteer-cli
- losslesscut
- vivliostyle
- selendroid
- single-file-cli
- ungoogled-chromium
- flaresolverr
- repath-studio
- gotenberg
- sitespeed-io
- sharedown
- tinymediamanager
- authentik

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
