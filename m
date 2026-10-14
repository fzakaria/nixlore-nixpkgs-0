From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 155.0.8059.39-1 -> 155.0.8059.79-1
Date: Wed, 14 Oct 2026 21:51:27 +0000
Message-ID: <574124.r5525168563@nixpkgs.nixlore.dev>
In-Reply-To: <574124@nixpkgs.nixlore.dev>
References: <574124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574124#pullrequestreview-5525168563
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/8i1p12i6hzsx136k06f7q5466z426kh6-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574124`
Commit: `c21ecfad0689f1fca5abc9f04ca1b383b2c0e787`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
