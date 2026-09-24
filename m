From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 153.0.8010.52-1 -> 154.0.8037.57-1
Date: Thu, 24 Sep 2026 23:12:11 +0000
Message-ID: <566648.r5311319019@nixpkgs.nixlore.dev>
In-Reply-To: <566648@nixpkgs.nixlore.dev>
References: <566648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566648#pullrequestreview-5311319019
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/rm4kv9rsp2pd6225h6w4x6x30gpz42s8-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566648`
Commit: `399d4cf0b0f3d72a5c496badefa888ebf3495757`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
