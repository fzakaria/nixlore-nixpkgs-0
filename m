From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 157.0.8103.50-1 -> 157.0.8103.78-1
Date: Fri, 13 Nov 2026 16:26:47 +0000
Message-ID: <587661.r5894545003@nixpkgs.nixlore.dev>
In-Reply-To: <587661@nixpkgs.nixlore.dev>
References: <587661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587661#pullrequestreview-5894545003
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/5d0xbdqfn9lrc37brspfz9c23b54llhs-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587661`
Commit: `62a17e19f22b3b43b0b5a8ca5d23729f4f510308`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
