From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chromium,chromedriver: 148.0.7778.96 -> 148.0.7778.167
Date: Wed, 13 May 2026 13:49:39 +0000
Message-ID: <519563.r4282256516@nixpkgs.nixlore.dev>
In-Reply-To: <519563@nixpkgs.nixlore.dev>
References: <519563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519563#pullrequestreview-4282256516
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A nixosTests.chromium
/nix/store/pzsp5b73pci27xrkpbs89if0zxgkhvk7-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519563 --skip-package sitespeed-io`
Commit: `f1294e21923f4d8064651dc6a7f65988df4f8cc8`

---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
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
