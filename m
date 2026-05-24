From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Which optional features should be enabled by default?
Date: Sun, 24 May 2026 16:46:41 +0000
Message-ID: <523678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523678
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a number of packages where enabling an optional feature requires bringing in a nontrivial library, such as `gpsd` or `avahi` ([Example 1](https://github.com/NixOS/nixpkgs/blob/f5e0041fc9b35ee7e086fa79baf388afba48d7a1/pkgs/by-name/di/direwolf/package.nix#L1-L22); [Example 2](https://github.com/NixOS/nixpkgs/blob/ab1436b980e30e768eb8fc386c978ee49e7c9247/pkgs/by-name/mo/monado/package.nix#L1-L63)). For things like CUDA or ROCm, following the `config` value is obviously the right way to go, but for the vast majority of packages right now, it's up to individual package maintainers to determine which dependencies to have installed by default and/or which combinations to expose as variants. However, this leaves users with no good model for what features they can expect when installing a package from nixpkgs, and can lead to disagreements between package maintainers that lead to PRs stalling (e.g. https://github.com/NixOS/nixpkgs/pull/498631/changes#r2915406526). Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523678
