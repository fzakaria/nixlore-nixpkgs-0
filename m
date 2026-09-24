From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 153.0.8010.52-1 -> 154.0.8037.57-1
Date: Thu, 24 Sep 2026 21:10:02 +0000
Message-ID: <566642.r5310258935@nixpkgs.nixlore.dev>
In-Reply-To: <566642@nixpkgs.nixlore.dev>
References: <566642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566642#pullrequestreview-5310258935
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/ssfapf7vdzy8rslyi22x6bmh66gjdv2n-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566642`
Commit: `b1662d0757cb796b11c6567de636102a1cb0eb16`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
