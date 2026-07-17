From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 150.0.7871.124-1 -> 150.0.7871.128-1
Date: Fri, 17 Jul 2026 11:39:21 +0000
Message-ID: <542911.r4722289673@nixpkgs.nixlore.dev>
In-Reply-To: <542911@nixpkgs.nixlore.dev>
References: <542911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542911#pullrequestreview-4722289673
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/2df11ag6ggrpyln1bd48lzq0h1db2rzp-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542911`
Commit: `a077c7d5a2f1185c19f88f97ccb1eff618d02036`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
