From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 140.0.7339.185-1 -> 140.0.7339.207-1
Date: Wed, 24 Sep 2025 21:20:27 +0000
Message-ID: <445883.r3264775156@nixpkgs.nixlore.dev>
In-Reply-To: <445883@nixpkgs.nixlore.dev>
References: <445883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445883#pullrequestreview-3264775156
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/wl5sxqnb3snjpi1rgwcldw485sbq6099-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445883`
Commit: `a654cf8deadefd14137eae9698cab608471bf231`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
