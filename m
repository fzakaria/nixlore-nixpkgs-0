From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ungoogled-chromium: 140.0.7339.80-1 -> 140.0.7339.127-1
Date: Thu, 11 Sep 2025 22:23:45 +0000
Message-ID: <442209.r3213805427@nixpkgs.nixlore.dev>
In-Reply-To: <442209@nixpkgs.nixlore.dev>
References: <442209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442209#pullrequestreview-3213805427
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/i6gws7f2p818lm2y0wh1a4aph0w15w5b-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442209`
Commit: `ad0c831d6076f1e1838179320bcf6d4cff8ea34a`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
