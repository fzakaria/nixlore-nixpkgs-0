From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.fused-effects: jailbreak for inspection-testing >= 0.6
Date: Fri, 08 Aug 2025 12:13:53 +0000
Message-ID: <431990.c3167681010@nixpkgs.nixlore.dev>
In-Reply-To: <431990@nixpkgs.nixlore.dev>
References: <431990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431990#issuecomment-3167681010
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431990`
Commit: `847899e52b79d20a26009c76b474fe3f3fd36117`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- haskellPackages.hinit
- haskellPackages.hinit.data
- haskellPackages.hinit.doc
- hinit
- hinit.data

  :white_check_mark: 14 packages built:

- haskellPackages.fused-effects
- haskellPackages.fused-effects-lens
- haskellPackages.fused-effects-lens.doc
- haskellPackages.fused-effects-optics
- haskellPackages.fused-effects-optics.doc
- haskellPackages.fused-effects-random
- haskellPackages.fused-effects-random.doc
- haskellPackages.fused-effects-readline
- haskellPackages.fused-effects-readline.doc
- haskellPackages.fused-effects.doc
- haskellPackages.monadic-bang
- haskellPackages.monadic-bang.doc
- haskellPackages.unclogging
- haskellPackages.unclogging.doc

---

(that was before the addition of selective, which increased the number of rebuilds a lot)
