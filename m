From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 141.0.7390.122-1 -> 142.0.7444.59-1
Date: Fri, 31 Oct 2025 22:10:58 +0000
Message-ID: <457363.r3406339505@nixpkgs.nixlore.dev>
In-Reply-To: <457363@nixpkgs.nixlore.dev>
References: <457363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457363#pullrequestreview-3406339505
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~ShellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/rks2xm3cwccpwrsq6z813ykm1psa4w5v-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457363`
Commit: `3097d479c9a583380fa5811c51efa375a3e18461`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
