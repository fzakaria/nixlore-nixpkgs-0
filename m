From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.09.3 -> 25.09.4
Date: Mon, 11 May 2026 22:41:01 +0000
Message-ID: <518430.r4267914893@nixpkgs.nixlore.dev>
In-Reply-To: <518430@nixpkgs.nixlore.dev>
References: <518430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518430#pullrequestreview-4267914893
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

re @euank's review: I confirm anki is already broken on [x86_64-darwin](https://hydra.nixos.org/build/328707293) and [aarch64-darwin](https://hydra.nixos.org/build/328707297) on Hydra. No new failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518430 --additional-package anki.tests`
Commit: `f7c91d08f14a9aa2ff610a8b67d9a6638c4b2785`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 10 packages built:

- anki
- anki-sync-server
- anki.doc
- anki.lib
- anki.man
- anki.tests.anki-sync-server
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
