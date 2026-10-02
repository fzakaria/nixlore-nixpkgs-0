From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 154.0.8037.57-1 -> 154.0.8037.97-1
Date: Fri, 02 Oct 2026 23:17:02 +0000
Message-ID: <569587.r5397760589@nixpkgs.nixlore.dev>
In-Reply-To: <569587@nixpkgs.nixlore.dev>
References: <569587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569587#pullrequestreview-5397760589
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/k18pi5sz4ddal6vcb5x0rbi5kw12bn7r-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569587`
Commit: `4473e01a6f6315dea52de9747e2cbebf633cfda6`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
