From: "safwannoobcoder" <safwannoobcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] waterfox: init at 6.6.17
Date: Fri, 14 Aug 2026 22:58:28 +0000
Message-ID: <552815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552815
X-GitHub-Login: safwannoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `waterfox-bin-unwrapped`, packaging the official prebuilt Linux binary
release of [Waterfox](https://www.waterfox.com), a Firefox-derived browser
focused on privacy and speed.

This is a binary-release package (fetches the official upstream tarball),
similar in structure to `librewolf-bin-unwrapped`. Waterfox has been
requested in nixpkgs multiple times over the years but was never packaged:

- https://github.com/NixOS/nixpkgs/issues/38617
- https://github.com/NixOS/nixpkgs/issues/153357
- https://github.com/NixOS/nixpkgs/issues/188883

I use this package myself daily on NixOS and have tested that it builds
and runs correctly.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested via `nix-build -A waterfox-bin-unwrapped`, confirmed the
      resulting binary launches correctly
- [x] Added myself as maintainer in `maintainers/maintainer-list.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552815
base-commit: 1b4d03e767747f1259ef602e0ddc3bcd116d4faa
