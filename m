From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 152.0.7977.64-1 -> 152.0.7977.75-1
Date: Wed, 02 Sep 2026 22:38:09 +0000
Message-ID: <559300.r5095893692@nixpkgs.nixlore.dev>
In-Reply-To: <559300@nixpkgs.nixlore.dev>
References: <559300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559300#pullrequestreview-5095893692
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/0v7dcx3y90cfxiz1fy3rfca56p0viss3-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559300`
Commit: `d1173f76d8fb2f202e9e1cfdb89dc5998bf597d9`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
