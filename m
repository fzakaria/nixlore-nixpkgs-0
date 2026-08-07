From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 151.0.7922.75-1 -> 151.0.7922.108-1
Date: Fri, 07 Aug 2026 19:16:58 +0000
Message-ID: <550259.r4885898546@nixpkgs.nixlore.dev>
In-Reply-To: <550259@nixpkgs.nixlore.dev>
References: <550259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550259#pullrequestreview-4885898546
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/wvnkb72k8pgiznqy1as06lmf41vky83s-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550259`
Commit: `1f8f2a2b25d6ee9a66658266d8b7695b1532f265`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tests.config-nix-unit
- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
