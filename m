From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 141.0.7390.122-1 -> 142.0.7444.59-1
Date: Fri, 31 Oct 2025 21:46:13 +0000
Message-ID: <457354.r3406287748@nixpkgs.nixlore.dev>
In-Reply-To: <457354@nixpkgs.nixlore.dev>
References: <457354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457354#pullrequestreview-3406287748
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~ShellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/8f6phjwvi8ghqsk88s01qp5mxyyf8b2a-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457354`
Commit: `a2d3f5eeaf6b0bc41bbcf4f78c2658f4ebc0410c`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
