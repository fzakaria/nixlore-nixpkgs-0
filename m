From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] {,ungoogled-}chromium,chromedriver: 146.0.7680.177 -> 147.0.7727.55
Date: Thu, 09 Apr 2026 00:28:16 +0000
Message-ID: <508063.r4079084265@nixpkgs.nixlore.dev>
In-Reply-To: <508063@nixpkgs.nixlore.dev>
References: <508063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508063#pullrequestreview-4079084265
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A chromedriver -A nixosTests.chromium --system aarch64-linux
/nix/store/l3bi5bgnc8d0zn049scfzdbh2k4mmg5j-chromedriver-unwrapped-147.0.7727.55
/nix/store/bmds0j3672kjbkagnzyrwrirxnxlzhp6-vm-test-run-chromium-stable

$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix --system x86_64-linux
/nix/store/716a0shwgrdygdlkk7a8fdqrs7cabmwn-vm-test-run-chromium-stable
/nix/store/lpv3yvnn3lb41hiarg8zg8jkbx0bvby6-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508063 --skip-package sitespeed-io`
Commit: `9baecd7e80a77f41c9c35f041158db4ca10d2510`

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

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
- undetected-chromedriver
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
