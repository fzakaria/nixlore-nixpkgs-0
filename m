From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 150.0.7871.128-1 -> 150.0.7871.181-1
Date: Thu, 23 Jul 2026 17:02:11 +0000
Message-ID: <544894.r4766395388@nixpkgs.nixlore.dev>
In-Reply-To: <544894@nixpkgs.nixlore.dev>
References: <544894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544894#pullrequestreview-4766395388
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/46abrhvgyj9rys9d24n2j5x06ql0lp68-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544894`
Commit: `6cb1bced1257dd18e4e7a23b40225ef55a10c3db`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
