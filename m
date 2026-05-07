From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] chromium,chromedriver: 147.0.7727.137 -> 148.0.7778.96
Date: Thu, 07 May 2026 19:12:06 +0000
Message-ID: <517678.r4247009948@nixpkgs.nixlore.dev>
In-Reply-To: <517678@nixpkgs.nixlore.dev>
References: <517678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517678#pullrequestreview-4247009948
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A nixosTests.chromium --system x86_64-linux
/nix/store/bizkcyx9p34nh7d7xrkga9gzyk2aaqs2-vm-test-run-chromium-stable

$ nix-build -A chromedriver -A nixosTests.chromium --system aarch64-linux
/nix/store/v9cz015kpxzlf46f61xygy3h32lc78wc-chromedriver-unwrapped-148.0.7778.96
/nix/store/6ngjszgy863cb10c1a4awp7s2lqx3q1b-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517678 --skip-package sitespeed-io`
Commit: `5d83b469e16422c97f9ff8b16c7c46e4c2cad70a`

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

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
- vhs
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
