From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ungoogled-chromium: 148.0.7778.178-1 -> 148.0.7778.215-1
Date: Fri, 29 May 2026 00:27:50 +0000
Message-ID: <525401.r4385659127@nixpkgs.nixlore.dev>
In-Reply-To: <525401@nixpkgs.nixlore.dev>
References: <525401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525401#pullrequestreview-4385659127
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/k4ac5aq1rw492gzq7kcqqhbchgr17q0l-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525401`
Commit: `a7624781771d5b05a0360a4c55471ac4df3b52e6`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
