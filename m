From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 141.0.7390.76 -> 141.0.7390.107
Date: Wed, 15 Oct 2025 19:18:15 +0000
Message-ID: <452250.r3341915560@nixpkgs.nixlore.dev>
In-Reply-To: <452250@nixpkgs.nixlore.dev>
References: <452250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452250#pullrequestreview-3341915560
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A nixosTests.chromium --system x86_64-linux
/nix/store/m8irfrfkhp7b17sdybr2m84mc5pcvvca-vm-test-run-chromium-stable

# nix-build -A chromedriver -A nixosTests.chromium --system aarch64-linux
/nix/store/kyf85xvkgfgdvisnvp664z3r0y2kdidh-chromedriver-unwrapped-141.0.7390.107
/nix/store/sfxwx8n97dc4x448zqx5v335xbhc1v1n-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452250 --skip-package sitespeed-io`
Commit: `0f624837a5667ea1b4ebbb5a96a962e5401c9d1f`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :white_check_mark: 26 packages built:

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
- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv
- undetected-chromedriver
- vhs
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
