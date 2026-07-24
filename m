From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 150.0.7871.181-1 -> 150.0.7871.186-1
Date: Fri, 24 Jul 2026 20:21:14 +0000
Message-ID: <545366.r4776424949@nixpkgs.nixlore.dev>
In-Reply-To: <545366@nixpkgs.nixlore.dev>
References: <545366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545366#pullrequestreview-4776424949
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/5cs5rzk5ca8qlapvbch1nzdwln3r4fsf-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545366`
Commit: `ca3cf20814eb2bf206f4e163e63ec4cacca8062b`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
