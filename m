From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 149.0.7827.155-1 -> 149.0.7827.196-1
Date: Thu, 25 Jun 2026 22:40:16 +0000
Message-ID: <535411.r4575503290@nixpkgs.nixlore.dev>
In-Reply-To: <535411@nixpkgs.nixlore.dev>
References: <535411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535411#pullrequestreview-4575503290
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/qn3pfbmp8n46mhinqgmdfywjczzpdrr9-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535411`
Commit: `ba4f4947add6a565c4d57cb821b37fbec8d9228c`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
