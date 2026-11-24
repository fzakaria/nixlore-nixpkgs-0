From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 158.0.8127.36-1 -> 158.0.8127.88-1
Date: Tue, 24 Nov 2026 21:05:15 +0000
Message-ID: <592651.r6047394259@nixpkgs.nixlore.dev>
In-Reply-To: <592651@nixpkgs.nixlore.dev>
References: <592651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592651#pullrequestreview-6047394259
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/ycxp0frd5c3m1cg41c1p58x1glfw1lxf-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592651`
Commit: `10e1436b6a0ce971d6d42becc172d79cc571e8bf`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
