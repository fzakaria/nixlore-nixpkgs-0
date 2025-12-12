From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ungoogled-chromium: 143.0.7499.40-1 -> 143.0.7499.109-1
Date: Fri, 12 Dec 2025 17:19:09 +0000
Message-ID: <470200.r3572866559@nixpkgs.nixlore.dev>
In-Reply-To: <470200@nixpkgs.nixlore.dev>
References: <470200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470200#pullrequestreview-3572866559
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/l4chfqn81irliimjc6zdqq6rlxgsqx6p-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470200`
Commit: `8498e076746b764965ff74e92eddd0ac45133681`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
