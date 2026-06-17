From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ungoogled-chromium: 149.0.7827.114-1 -> 149.0.7827.155-1
Date: Wed, 17 Jun 2026 22:42:03 +0000
Message-ID: <532780.r4520142137@nixpkgs.nixlore.dev>
In-Reply-To: <532780@nixpkgs.nixlore.dev>
References: <532780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532780#pullrequestreview-4520142137
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/nl30fcvj9wjrmdbzbkgpk3681cw2fr1f-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532780`
Commit: `7f02cb4b35b5c1e99631b12200e87c84cc4474c8`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
