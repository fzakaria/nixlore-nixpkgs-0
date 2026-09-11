From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust/hooks: remap build dir to /build on Darwin
Date: Fri, 11 Sep 2026 14:23:18 +0000
Message-ID: <561970.c5635896022@nixpkgs.nixlore.dev>
In-Reply-To: <561970@nixpkgs.nixlore.dev>
References: <561970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561970#issuecomment-5635896022
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561970 --package hexyl --package python3Packages.pydantic-core --package tests.rust-hooks.cargoSetupHookRemapBuildDir --package cargo`
Commit: `d177f79145f4fbae9f64746eea9a7ffc72d15f53`

---
### `x86_64-linux`

  ✅ 4 packages built:

- cargo
- tests.rust-hooks.cargoSetupHookRemapBuildDir
- python3Packages.pydantic-core
- hexyl

---

Addiitonal check
```
nolith in 🌐 saturnix in .cache/nixpkgs-review/pr-561970 via ❄️  impure (review-shell)
❯ for a in hexyl python3Packages.pydantic-core cargo tests.rust-hooks.cargoSetupHookRemapBuildDir; do
  if nix build -f ./nixpkgs "$a" --no-link --rebuild --keep-failed; then
    echo "REPRODUCIBLE: $a"
  else
    echo "NOT REPRODUCIBLE: $a"
  fi
done
REPRODUCIBLE: hexyl
REPRODUCIBLE: python3Packages.pydantic-core
REPRODUCIBLE: cargo
REPRODUCIBLE: tests.rust-hooks.cargoSetupHookRemapBuildDir
```
