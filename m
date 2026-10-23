From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 155.0.8059.84-1 -> 156.0.8078.47-1
Date: Fri, 23 Oct 2026 19:08:41 +0000
Message-ID: <577632.r5633244375@nixpkgs.nixlore.dev>
In-Reply-To: <577632@nixpkgs.nixlore.dev>
References: <577632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577632#pullrequestreview-5633244375
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/anw9nxa0yhxxlx4gw25h4x651p7ichcr-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577632`
Commit: `7cbd7db345728195e3b26dc17c8984e71e9cd6d9`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
