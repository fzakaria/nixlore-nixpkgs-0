From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 138.0.7204.183 -> 139.0.7258.66
Date: Wed, 06 Aug 2025 12:21:50 +0000
Message-ID: <431319.r3092281320@nixpkgs.nixlore.dev>
In-Reply-To: <431319@nixpkgs.nixlore.dev>
References: <431319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431319#pullrequestreview-3092281320
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
# nix-build -A chromedriver -A nixosTests.chromium --system aarch64-linux
/nix/store/myhzbily4fya31wvy8c31rnjnzl3xfh6-chromedriver-unwrapped-139.0.7258.66
/nix/store/p15f5zg903zzbcvhp1pq001qs0bb6mnh-vm-test-run-chromium-stable

# nix-build -A nixosTests.chromium --system x86_64-linux
/nix/store/x0j6w57gll2hapy17wkc58zhqbzix055-vm-test-run-chromium-stable
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431319`
Commit: `0ae3270e59e3b221a2ccbd9579527c0666263804`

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
