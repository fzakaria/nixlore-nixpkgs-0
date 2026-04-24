From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 147.0.7727.101-1 -> 147.0.7727.116-1
Date: Fri, 24 Apr 2026 19:36:36 +0000
Message-ID: <513151.r4172960259@nixpkgs.nixlore.dev>
In-Reply-To: <513151@nixpkgs.nixlore.dev>
References: <513151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513151#pullrequestreview-4172960259
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513151`
Commit: `9b69321d9e57075c70c92912fc3b758e38f54cdf`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/529x1hb1qvn8cd6cam33binjnv7srqls-vm-test-run-chromium-ungoogled
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
