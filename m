From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 149.0.7827.114-1 -> 149.0.7827.155-1
Date: Wed, 17 Jun 2026 21:02:26 +0000
Message-ID: <532781.r4519605291@nixpkgs.nixlore.dev>
In-Reply-To: <532781@nixpkgs.nixlore.dev>
References: <532781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532781#pullrequestreview-4519605291
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/65zz6nnnjk41a9skm01ckc98jq4avi7z-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532781`
Commit: `1071706e747fa164f2a4f4639069520d4c955cd6`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
