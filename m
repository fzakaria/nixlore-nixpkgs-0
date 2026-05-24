From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting `meta.problems` cause eval CI to fail!
Date: Sun, 24 May 2026 18:33:00 +0000
Message-ID: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When adding `meta.problems` on a package, it causes the eval CI to fail because the derivation emits a warning!

- see: https://github.com/NixOS/nixpkgs/pull/522364

A handler should probly be added somewhere in this section https://github.com/NixOS/nixpkgs/blob/1814d5ebd7ddc14b3f50460e1d726dbf2b74838e/ci/eval/outpaths.nix#L30 (@jopejoe1's suggestion)

##

Feature introduced by @infinisil #494416

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523712
