From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ungoogled-chromium: 143.0.7499.109-1 -> 143.0.7499.146-1
Date: Wed, 17 Dec 2025 19:50:39 +0000
Message-ID: <471748.r3589396036@nixpkgs.nixlore.dev>
In-Reply-To: <471748@nixpkgs.nixlore.dev>
References: <471748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471748#pullrequestreview-3589396036
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/18px3hqr5n0aaklhgvxyhhv38ha2bpa7-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471748`
Commit: `93330f977e1faa28f7d7505dcaad4a43561613ff`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
