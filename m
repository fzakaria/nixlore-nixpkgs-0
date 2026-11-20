From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 157.0.8103.78-1 -> 158.0.8127.36-1
Date: Fri, 20 Nov 2026 19:20:10 +0000
Message-ID: <590934.r5998137451@nixpkgs.nixlore.dev>
In-Reply-To: <590934@nixpkgs.nixlore.dev>
References: <590934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590934#pullrequestreview-5998137451
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/87ydjkip81glphbgzvsb3aifdklp8b7g-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590934`
Commit: `16efc765f0e0b95e3244de4907edbf2a12c4c1f8`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
