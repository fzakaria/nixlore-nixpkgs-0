From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ungoogled-chromium: 143.0.7499.146-1 -> 143.0.7499.169-1
Date: Sat, 20 Dec 2025 18:14:00 +0000
Message-ID: <472567.r3601214290@nixpkgs.nixlore.dev>
In-Reply-To: <472567@nixpkgs.nixlore.dev>
References: <472567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472567#pullrequestreview-3601214290
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/4kx115n2lzjsdhw47f9wircbgjaj0rqg-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472567`
Commit: `ab5c42b94298e602d77da3c57395319a542337f4`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
