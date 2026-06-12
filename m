From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 149.0.7827.53-1 -> 149.0.7827.102-1
Date: Fri, 12 Jun 2026 10:39:21 +0000
Message-ID: <531007.r4484839067@nixpkgs.nixlore.dev>
In-Reply-To: <531007@nixpkgs.nixlore.dev>
References: <531007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531007#pullrequestreview-4484839067
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/zz31kxafv0bfpiqjs5zmcrybra861xa6-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531007`
Commit: `dbc1de22d763e6ecacd4fbe485c8d5b14d9c997e`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
