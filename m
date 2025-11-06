From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 142.0.7444.59-2 -> 142.0.7444.134-1
Date: Thu, 06 Nov 2025 21:58:14 +0000
Message-ID: <459271.r3430722879@nixpkgs.nixlore.dev>
In-Reply-To: <459271@nixpkgs.nixlore.dev>
References: <459271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459271#pullrequestreview-3430722879
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/l92ahsg3v57p2kjli1r7s6fx3yzgnj4c-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459271`
Commit: `ca2fa5a4ab91d03afac210360715fadb96521eb0`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
