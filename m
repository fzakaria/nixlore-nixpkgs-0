From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 150.0.7871.128-1 -> 150.0.7871.181-1
Date: Thu, 23 Jul 2026 15:02:55 +0000
Message-ID: <544887.r4765403400@nixpkgs.nixlore.dev>
In-Reply-To: <544887@nixpkgs.nixlore.dev>
References: <544887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544887#pullrequestreview-4765403400
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/6ilw36zgla55zsii58i2ndv04qxsgcrf-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544887`
Commit: `0337b01dec1597d617cf7df780ecfee2c0f753f5`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
