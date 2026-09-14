From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 152.0.7977.82-1 -> 153.0.8010.36-1
Date: Mon, 14 Sep 2026 22:05:46 +0000
Message-ID: <563315.r5203379217@nixpkgs.nixlore.dev>
In-Reply-To: <563315@nixpkgs.nixlore.dev>
References: <563315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563315#pullrequestreview-5203379217
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/ch354bq1z5qagw3vbz0d22njks9jmalg-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563315`
Commit: `ad34cf417069a302459fcaf84eeaf274a666a438`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
