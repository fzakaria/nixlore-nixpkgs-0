From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ungoogled-chromium: 158.0.8127.107-1 -> 159.0.8154.58-1
Date: Thu, 10 Dec 2026 16:19:44 +0000
Message-ID: <600343.r6283801519@nixpkgs.nixlore.dev>
In-Reply-To: <600343@nixpkgs.nixlore.dev>
References: <600343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600343#pullrequestreview-6283801519
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/v5blccjfjghr677q4dajn5mhgswvr3fc-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600343`
Commit: `d4ac5c66ee18ef53745fe73cc4d63f14f7a8c5b2`

---
### `x86_64-linux`

  ✅ 2 packages built:

- ungoogled-chromium
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
