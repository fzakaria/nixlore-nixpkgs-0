From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 142.0.7444.59-2 -> 142.0.7444.134-1
Date: Thu, 06 Nov 2025 22:20:29 +0000
Message-ID: <459279.r3430777362@nixpkgs.nixlore.dev>
In-Reply-To: <459279@nixpkgs.nixlore.dev>
References: <459279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459279#pullrequestreview-3430777362
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/s4za01zy3dhqixc7fdqb7kv1xjzqhp7d-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459279`
Commit: `9bc97698cb44f6be08fda82ec1f228d794871944`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
