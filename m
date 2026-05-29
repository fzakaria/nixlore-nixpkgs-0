From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 148.0.7778.178-1 -> 148.0.7778.215-1
Date: Fri, 29 May 2026 00:12:04 +0000
Message-ID: <525397.r4385607152@nixpkgs.nixlore.dev>
In-Reply-To: <525397@nixpkgs.nixlore.dev>
References: <525397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525397#pullrequestreview-4385607152
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/65ys48n79jjscg86p9q3n1l1pkvd5lx6-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525397`
Commit: `86522e097a4e8c4a31a2be13f3a66727a29e6c43`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
