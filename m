From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 155.0.8059.39-1 -> 155.0.8059.79-1
Date: Wed, 14 Oct 2026 23:52:25 +0000
Message-ID: <574174.r5526225977@nixpkgs.nixlore.dev>
In-Reply-To: <574174@nixpkgs.nixlore.dev>
References: <574174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574174#pullrequestreview-5526225977
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/0kg2qinqncrw2mkm35sildbvqgxqa8b5-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574174`
Commit: `2e83694f95f25ec52a31cba076a5149fdd948fb4`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
