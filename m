From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 151.0.7922.173-1 -> 152.0.7977.64-1
Date: Thu, 27 Aug 2026 18:37:18 +0000
Message-ID: <557104.r5044420145@nixpkgs.nixlore.dev>
In-Reply-To: <557104@nixpkgs.nixlore.dev>
References: <557104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557104#pullrequestreview-5044420145
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/6rr4nlf2384362hb9vyk5rpyq8i87bsm-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557104`
Commit: `2dd8d32dcf76967680166415c90075674fc0807b`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
