From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 149.0.7827.114-1 -> 149.0.7827.155-1
Date: Wed, 17 Jun 2026 20:43:16 +0000
Message-ID: <532751.r4519472677@nixpkgs.nixlore.dev>
In-Reply-To: <532751@nixpkgs.nixlore.dev>
References: <532751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532751#pullrequestreview-4519472677
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/i2hafwvbpbdqzcvzrpgd9b3bqmx5675v-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532751`
Commit: `7e6ed247535f2f736ca8ac4bb198c5f1db93a22d`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
