From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 143.0.7499.40 -> 143.0.7499.109
Date: Fri, 12 Dec 2025 13:52:24 +0000
Message-ID: <469932.r3571909087@nixpkgs.nixlore.dev>
In-Reply-To: <469932@nixpkgs.nixlore.dev>
References: <469932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469932#pullrequestreview-3571909087
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A nixosTests.chromium
/nix/store/92a4hsg42y43ip6k6vzgvckia167x1fd-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469932 --skip-package sitespeed-io`
Commit: `b78a12f99f7f34db28d6025c404274eba90e7b6c`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :white_check_mark: 24 packages built:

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
- vhs
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
