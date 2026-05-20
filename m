From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 148.0.7778.167-1 -> 148.0.7778.178-1
Date: Wed, 20 May 2026 17:01:06 +0000
Message-ID: <522295.r4330553681@nixpkgs.nixlore.dev>
In-Reply-To: <522295@nixpkgs.nixlore.dev>
References: <522295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522295#pullrequestreview-4330553681
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/qf7xzzzb1yy7k3vpffq1cgf3h21l6md3-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522295`
Commit: `8236d77fd8958b4984a1ae2817b615a9a050bea9`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
