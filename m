From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ungoogled-chromium: 147.0.7727.137-1 -> 148.0.7778.96-1
Date: Fri, 08 May 2026 02:47:58 +0000
Message-ID: <517879.r4249168080@nixpkgs.nixlore.dev>
In-Reply-To: <517879@nixpkgs.nixlore.dev>
References: <517879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517879#pullrequestreview-4249168080
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/wcsg7lh3wp7nwg7ql9mak6nifws8mm8w-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517879`
Commit: `e14fb992a473df38a2448dcb82130ac63577d651`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
