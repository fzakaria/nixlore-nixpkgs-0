From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chromium: fix unsubstituted placeholders in `.desktop`
Date: Mon, 19 Jan 2026 14:42:28 +0000
Message-ID: <481494.r3678423213@nixpkgs.nixlore.dev>
In-Reply-To: <481494@nixpkgs.nixlore.dev>
References: <481494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481494#pullrequestreview-3678423213
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled -A stable nixos/tests/chromium.nix
/nix/store/n4vzzb90mv6m18mbg0bkisyiv1zs5ba6-vm-test-run-chromium-ungoogled
/nix/store/9c6r1fk7s7byzxx79rmf3l40ksv0nc0g-vm-test-run-chromium-stable
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481494`
Commit: `7ea1f51cf14ec0eb841942e46b59da4e4ff7957b`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- aws-azure-login
- chromium
- chromium.sandbox
- decktape
- fast-cli (nodePackages.fast-cli)
- flaresolverr
- google-lighthouse
- gotenberg
- gotenberg.hyphen
- grafana-kiosk
- html2pdf
- mermaid-cli
- mermaid-filter
- nodePackages_latest.fast-cli
- percollate
- puppeteer-cli
- sharedown
- single-file-cli
- sitespeed-io
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vhs
- vscode-extensions.yzane.markdown-pdf
- wayback

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
