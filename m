From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] {ungoogled-,}chromium,chromedriver: 149.0.7827.102 -> 149.0.7827.114
Date: Fri, 12 Jun 2026 17:15:06 +0000
Message-ID: <531086.r4487732046@nixpkgs.nixlore.dev>
In-Reply-To: <531086@nixpkgs.nixlore.dev>
References: <531086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531086#pullrequestreview-4487732046
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/36g9f607m0xxsh20mh7j892x13iqr8rx-vm-test-run-chromium-stable
/nix/store/01jlvppjgi1vm1jp110v0s067qzv7b4a-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531086`
Commit: `c90095eef13b31772a6bc93ce8af4b82fad04793`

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
