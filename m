From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ungoogled-chromium: 148.0.7778.167-1 -> 148.0.7778.178-1
Date: Wed, 20 May 2026 18:55:54 +0000
Message-ID: <522302.r4331379688@nixpkgs.nixlore.dev>
In-Reply-To: <522302@nixpkgs.nixlore.dev>
References: <522302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522302#pullrequestreview-4331379688
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/n40vc31sin0q8wgrrilbz7syncycli17-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522302`
Commit: `3cdb49ece6829e3f0f797d7e6833c1da1f28c8a9`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
