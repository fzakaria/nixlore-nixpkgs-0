From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chromium,chromedriver: 148.0.7778.215 -> 149.0.7827.53
Date: Wed, 03 Jun 2026 12:27:39 +0000
Message-ID: <527480.r4418463122@nixpkgs.nixlore.dev>
In-Reply-To: <527480@nixpkgs.nixlore.dev>
References: <527480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527480#pullrequestreview-4418463122
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A nixosTests.chromium --system x86_64-linux
/nix/store/9nl89wn2l1cgac8aalj8bvxc58mh1b4v-vm-test-run-chromium-stable

$ nix-build -A chromedriver -A nixosTests.chromium --system aarch64-linux
/nix/store/p9a74ldpwx4dbjs2l4ppaawcvkw8h86w-chromedriver-unwrapped-149.0.7827.53
/nix/store/6hvh5gqxsms5lfkd4wmg5hvms72w7hjq-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527480 --skip-package sitespeed-io --skip-package sharedown`
Commit: `3935611d08751b59d1645089cdbf3267d9333fd3`

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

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
- single-file-cli
- undetected-chromedriver
- vhs
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
