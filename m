From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] {,ungoogled-}chromium,chromedriver: 149.0.7827.196 -> 149.0.7827.200
Date: Fri, 26 Jun 2026 21:45:42 +0000
Message-ID: <535824.r4582926891@nixpkgs.nixlore.dev>
In-Reply-To: <535824@nixpkgs.nixlore.dev>
References: <535824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535824#pullrequestreview-4582926891
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/pyz5r8dv34pd3cx6w9sjvdg4hc08hmx0-vm-test-run-chromium-stable
/nix/store/kp3ampylcik4imdwlv4bxkhkjy26y9dm-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535824 --skip-package sitespeed-io`
Commit: `eb197cfed7927b14ee6cc88d51f3fddd68e03a3e`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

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
- vscode-extensions.yzane.markdown-pdf
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
