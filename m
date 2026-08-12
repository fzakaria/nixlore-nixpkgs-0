From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] {,ungoogled-}chromium,chromedriver: 151.0.7922.108 -> 151.0.7922.137
Date: Wed, 12 Aug 2026 22:20:26 +0000
Message-ID: <551986.r4921611955@nixpkgs.nixlore.dev>
In-Reply-To: <551986@nixpkgs.nixlore.dev>
References: <551986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551986#pullrequestreview-4921611955
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/zdpy3g1vklxwksqks720r21fg87k8pgk-vm-test-run-chromium-stable
/nix/store/k5p0lyp8zlgfv6dm9n75iyz9j1xp3qfj-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551986`
Commit: `d160af909b418f7fdb3fa46d32f9db73c7a1b8bf`

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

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
- sitespeed-io
- undetected-chromedriver
- ungoogled-chromium
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
