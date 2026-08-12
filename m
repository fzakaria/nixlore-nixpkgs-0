From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {,ungoogled-}chromium,chromedriver: 151.0.7922.108 -> 151.0.7922.137
Date: Wed, 12 Aug 2026 18:17:43 +0000
Message-ID: <551928.r4919779187@nixpkgs.nixlore.dev>
In-Reply-To: <551928@nixpkgs.nixlore.dev>
References: <551928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551928#pullrequestreview-4919779187
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/2vfdcwm285847idgjm672xs0933w0m23-vm-test-run-chromium-stable
/nix/store/klgclqbwrc4knqialyw55j3vwn8n0azf-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551928 --skip-package sitespeed-io`
Commit: `9259541b1652dae633707ff840858fd397df66bc`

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
- undetected-chromedriver
- ungoogled-chromium
- vhs
- vivliostyle
- vscode-extensions.yzane.markdown-pdf
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
