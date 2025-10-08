From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 141.0.7390.54 -> 141.0.7390.65
Date: Wed, 08 Oct 2025 21:16:43 +0000
Message-ID: <450005.r3316553229@nixpkgs.nixlore.dev>
In-Reply-To: <450005@nixpkgs.nixlore.dev>
References: <450005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450005#pullrequestreview-3316553229
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
# nix-build -A nixosTests.chromium
/nix/store/mgn32zi0qyakvidc34nyqqsb6r9ra10a-vm-test-run-chromium-stable
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450005`
Commit: `5f5d08e76b73e9c649b568b5fee9afa60f90e91d`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :white_check_mark: 25 packages built:

- authentik
- aws-azure-login
- chromedriver
- chromium
- chromium.sandbox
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
- sitespeed-io
- undetected-chromedriver
- vhs
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
