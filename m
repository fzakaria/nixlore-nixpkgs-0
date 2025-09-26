From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 140.0.7339.185-1 -> 140.0.7339.207-1
Date: Fri, 26 Sep 2025 00:10:33 +0000
Message-ID: <445888.r3269769102@nixpkgs.nixlore.dev>
In-Reply-To: <445888@nixpkgs.nixlore.dev>
References: <445888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445888#pullrequestreview-3269769102
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/wr9ybjvh19ks2b258g8axb9gmk9lgxp6-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445888`
Commit: `51b1f42a59db414a0fd52e8f8c3041ceb220b010`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
