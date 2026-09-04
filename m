From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 152.0.7977.75-1 -> 152.0.7977.82-1
Date: Fri, 04 Sep 2026 21:27:31 +0000
Message-ID: <560013.r5117984789@nixpkgs.nixlore.dev>
In-Reply-To: <560013@nixpkgs.nixlore.dev>
References: <560013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560013#pullrequestreview-5117984789
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/qhpm2yz8y21nx5g2ipglgijw0xzy2f5p-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560013`
Commit: `531c1b0b4fec5f3c2adbf72986001a7ac43693c2`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
