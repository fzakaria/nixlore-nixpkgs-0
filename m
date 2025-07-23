From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 138.0.7204.157 -> 138.0.7204.168
Date: Wed, 23 Jul 2025 11:52:47 +0000
Message-ID: <427616.r3047020341@nixpkgs.nixlore.dev>
In-Reply-To: <427616@nixpkgs.nixlore.dev>
References: <427616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427616#pullrequestreview-3047020341
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A nixosTests.chromium --system x86_64-linux
/nix/store/wb60wdf5afd65xnczv7d5jfjbad35vf1-vm-test-run-chromium-stable

# nix-build -A nixosTests.chromium --system aarch64-linux
/nix/store/kpqbrs0l40js36k3a3yb5rblnknkliri-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427616`
Commit: `70a619a68843b4e726ff40719657d2b00b68a81c`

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
