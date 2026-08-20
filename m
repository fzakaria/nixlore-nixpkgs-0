From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 151.0.7922.137-1 -> 151.0.7922.169-1
Date: Thu, 20 Aug 2026 20:24:35 +0000
Message-ID: <554805.r4987032859@nixpkgs.nixlore.dev>
In-Reply-To: <554805@nixpkgs.nixlore.dev>
References: <554805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554805#pullrequestreview-4987032859
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/z48pxnz06yk0ah83c6wfbib9fy0sfsvv-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554805`
Commit: `7e468c2f38c807a37f73d45051d15552b0e9cffd`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
