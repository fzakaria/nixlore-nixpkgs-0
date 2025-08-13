From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 139.0.7258.66 -> 139.0.7258.127
Date: Wed, 13 Aug 2025 14:26:07 +0000
Message-ID: <433330.r3116294031@nixpkgs.nixlore.dev>
In-Reply-To: <433330@nixpkgs.nixlore.dev>
References: <433330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433330#pullrequestreview-3116294031
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A nixosTests.chromium --system x86_64-linux
/nix/store/a75ksiwn2409iyksfk5kpg3i7bhan0jj-vm-test-run-chromium-stable

# nix-build -A chromedriver -A nixosTests.chromium --system aarch64-linux
/nix/store/q9ijv5kxlnxcq1ci61w6z727frg32q1f-chromedriver-unwrapped-139.0.7258.127
/nix/store/i0kmpb3ahbn333sc1nmm5lc1485695yh-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433330`
Commit: `c16aec21b142f6bf51b338f9a2859e1f511ac61c`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :white_check_mark: 24 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
- decktape
- fast-cli
- flaresolverr
- google-lighthouse
- gotenberg
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- percollate
- puppeteer-cli
- selendroid
- selenium-server-standalone
- sharedown
- single-file-cli
- sitespeed-io
- undetected-chromedriver
- vhs
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
