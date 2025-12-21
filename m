From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariokart64recomp: 0.9.1-unstable-2025-10-02 -> 0.9.1-unstable-2025-10-15, fix fetching src
Date: Sun, 21 Dec 2025 21:17:22 +0000
Message-ID: <470879.c3679498033@nixpkgs.nixlore.dev>
In-Reply-To: <470879@nixpkgs.nixlore.dev>
References: <470879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470879#issuecomment-3679498033
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires the rom in the nix store, otherwise src updated and builds:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470879 --additional-package mariokart64recomp.src`
Commit: `2e63ed873a81906a187ce53a5a6b490f698943e6`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mariokart64recomp
- mariokart64recomp.src
