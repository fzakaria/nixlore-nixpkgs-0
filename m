From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chromium,chromedriver: 152.0.7977.82 -> 153.0.8010.36
Date: Thu, 10 Sep 2026 10:19:46 +0000
Message-ID: <561824.r5165844604@nixpkgs.nixlore.dev>
In-Reply-To: <561824@nixpkgs.nixlore.dev>
References: <561824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561824#pullrequestreview-5165844604
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A chromium -A nixosTests.chromium -A chromedriver --system x86_64-linux
/nix/store/rmrw4pjm6fs2zfizgnm403hwpasizx7f-chromium-153.0.8010.36
/nix/store/4xzs92v6v9444jgch9ri3lwzimyhk4cc-vm-test-run-chromium-stable
/nix/store/vx7cnznvf2rgj52y2qrk94y7qlhbbs50-chromedriver-unwrapped-153.0.8010.36

$ nix-build -A chromium -A nixosTests.chromium -A chromedriver --system aarch64
/nix/store/pgz5rh0b5npms33qhflvrfian4094hlc-chromium-153.0.8010.36
/nix/store/42xfvhhcadail5jy1ij0bcjrxny3a4z7-vm-test-run-chromium-stable
/nix/store/sswzljijflvj04a4bw23sqx0zb5iz22g-chromedriver-unwrapped-153.0.8010.36
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561824`
Commit: `930d0c552316effbf8217a7129624a41a2c1123e`

---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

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
- vhs
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
