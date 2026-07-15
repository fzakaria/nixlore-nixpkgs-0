From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chromium,chromedriver: 150.0.7871.114 -> 150.0.7871.124
Date: Wed, 15 Jul 2026 13:16:42 +0000
Message-ID: <541977.r4704423587@nixpkgs.nixlore.dev>
In-Reply-To: <541977@nixpkgs.nixlore.dev>
References: <541977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541977#pullrequestreview-4704423587
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A nixosTests.chromium
/nix/store/gv4j70yxnjdliqv0n10d88wg8bcmhxn4-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541977 --skip-package sitespeed-io`
Commit: `034023ca7f0c158b6bdd02434d00064b97209981`

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- decktape
- flaresolverr
- google-lighthouse
- gotenberg
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- puppeteer-cli
- repath-studio
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- undetected-chromedriver
- vhs
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
