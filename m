From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 139.0.7258.66 -> 139.0.7258.127
Date: Wed, 13 Aug 2025 09:32:09 +0000
Message-ID: <433236.c3182979636@nixpkgs.nixlore.dev>
In-Reply-To: <433236@nixpkgs.nixlore.dev>
References: <433236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433236#issuecomment-3182979636
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~bash
# nix-build -A nixosTests.chromium --system x86_64-linux
/nix/store/8rqhgwdbvllijn37pb0ypf5na4xs27cr-vm-test-run-chromium-stable

# nix-build -A chromedriver -A nixosTests.chromium --system aarch64-linux
/nix/store/q9ijv5kxlnxcq1ci61w6z727frg32q1f-chromedriver-unwrapped-139.0.7258.127
/nix/store/i0kmpb3ahbn333sc1nmm5lc1485695yh-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433236`
Commit: `034e28eb3104d78751a23035fdcf78c6424cf847`

---
### `x86_64-linux`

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
