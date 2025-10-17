From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 141.0.7390.76-1 -> 141.0.7390.107-1
Date: Fri, 17 Oct 2025 13:46:42 +0000
Message-ID: <452930.r3350450391@nixpkgs.nixlore.dev>
In-Reply-To: <452930@nixpkgs.nixlore.dev>
References: <452930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452930#pullrequestreview-3350450391
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/jmjwkmhricwwcca8ppx7h9gvi7kh53dp-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452930`
Commit: `0d2b1dc16fc69fd5dadc1004bf35472638d279d5`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
