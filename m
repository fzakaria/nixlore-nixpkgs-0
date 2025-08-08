From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.fused-effects: jailbreak for inspection-testing >= 0.6
Date: Fri, 08 Aug 2025 12:18:42 +0000
Message-ID: <431990.c3167696395@nixpkgs.nixlore.dev>
In-Reply-To: <431990@nixpkgs.nixlore.dev>
References: <431990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431990#issuecomment-3167696395
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And with the selective change, the previously failing packages build as well:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431990 --package haskellPackages.hinit --package hinit`
Commit: `54487675162345ab2e9f7715fed5e802733c0930`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- haskellPackages.hinit
- haskellPackages.hinit.data (haskellPackages.hinit.data.data, haskellPackages.hinit.data.doc)
- haskellPackages.hinit.doc (haskellPackages.hinit.doc.data, haskellPackages.hinit.doc.doc)
- hinit
- hinit.data (hinit.data.data)

---

I did not bother to run the full nixpkgs-review for that selective change.
