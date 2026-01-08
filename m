From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 143.0.7499.169-1 -> 143.0.7499.192-1
Date: Thu, 08 Jan 2026 03:14:37 +0000
Message-ID: <477952.r3637509251@nixpkgs.nixlore.dev>
In-Reply-To: <477952@nixpkgs.nixlore.dev>
References: <477952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477952#pullrequestreview-3637509251
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/dsl1w3z0ns90cvkjhkggb8as8vyxkiq7-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477952`
Commit: `08caaa8dcf8ecad9317589b6a06adedfa6d33703`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
