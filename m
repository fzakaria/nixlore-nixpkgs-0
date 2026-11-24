From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chromium,chromedriver: 158.0.8127.36 -> 158.0.8127.88
Date: Tue, 24 Nov 2026 19:31:49 +0000
Message-ID: <592357.r6045975164@nixpkgs.nixlore.dev>
In-Reply-To: <592357@nixpkgs.nixlore.dev>
References: <592357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592357#pullrequestreview-6045975164
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable nixos/tests/chromium.nix
/nix/store/2rggbv0j5qszidgxdppcr6cgzzbpia7b-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592357`
Commit: `147099bc835685d6ef4833d404e7973842e8ddad`

---
### `x86_64-linux`

  ✅ 23 packages built:

- chromedriver
- chromium
- decktape
- aws-azure-login
- google-lighthouse
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- flaresolverr
- percollate
- puppeteer-cli
- selenium-server-standalone
- selendroid
- single-file-cli
- repath-studio
- undetected-chromedriver
- vhs
- wayback
- gotenberg
- authentik
- sitespeed-io
- sharedown

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
