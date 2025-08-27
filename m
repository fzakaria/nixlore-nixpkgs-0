From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 139.0.7258.138-1 -> 139.0.7258.154-1
Date: Wed, 27 Aug 2025 17:35:28 +0000
Message-ID: <437585.r3161033780@nixpkgs.nixlore.dev>
In-Reply-To: <437585@nixpkgs.nixlore.dev>
References: <437585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437585#pullrequestreview-3161033780
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/p8kkviggcxqvhx57754mkgwld5nqz1z4-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437585`
Commit: `f0dce1b196764dd601a2581d2e9847c547e920c4`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
