From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chromium,chromedriver: 157.0.8103.50 -> 157.0.8103.78
Date: Thu, 12 Nov 2026 23:05:59 +0000
Message-ID: <587365.r5883373071@nixpkgs.nixlore.dev>
In-Reply-To: <587365@nixpkgs.nixlore.dev>
References: <587365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587365#pullrequestreview-5883373071
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A nixosTests.chromium
/nix/store/g1szkk6qib38xbilyw3kqxs3mhqgq02m-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587365 --skip-package sharedown --skip-package repath-studio --skip-package sitespeed-io`
Commit: `3e04f801401aeb8f6a1c0deac9522531d2c1b023`

---
### `x86_64-linux`

  ✅ 20 packages built:

- selendroid
- chromedriver
- selenium-server-standalone
- aws-azure-login
- chromium
- vhs
- mermaid-cli
- percollate
- puppeteer-cli
- undetected-chromedriver
- decktape
- html2pdf
- wayback
- mermaid-filter
- grafana-kiosk
- single-file-cli
- google-lighthouse
- flaresolverr
- gotenberg
- authentik

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
