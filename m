From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chromium,chromedriver: 140.0.7339.80 -> 140.0.7339.127
Date: Wed, 10 Sep 2025 20:28:50 +0000
Message-ID: <441761.r3207707901@nixpkgs.nixlore.dev>
In-Reply-To: <441761@nixpkgs.nixlore.dev>
References: <441761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441761#pullrequestreview-3207707901
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A nixosTests.chromium --system x86_64-linux
/nix/store/fiapwlwb8r9adwj0dwysjs3dx219r4mh-vm-test-run-chromium-stable

# nix-build -A nixosTests.chromium -A chromedriver --system aarch64-linux
/nix/store/rg5xwa8s7vhdk0a1akm97w7754ck1di4-vm-test-run-chromium-stable
/nix/store/ypx4ws9ry62rh1652bakrzjk6q8sysxb-chromedriver-unwrapped-140.0.7339.127
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441761`
Commit: `79121895fe7ffb3fa3fbedf7ef0311697a7b7ddb`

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
