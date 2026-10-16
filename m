From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 155.0.8059.79-1 -> 155.0.8059.84-1
Date: Fri, 16 Oct 2026 21:02:14 +0000
Message-ID: <574971.r5553665716@nixpkgs.nixlore.dev>
In-Reply-To: <574971@nixpkgs.nixlore.dev>
References: <574971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574971#pullrequestreview-5553665716
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/smz85zfxbm9ih4dw7mw3irp9wkb6wknm-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574971`
Commit: `1d5b0f892b7a2c473f86b7d423550b64b8c32de0`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
