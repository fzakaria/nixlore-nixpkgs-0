From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libtree: use custom binary for tests to package for darwin too
Date: Sat, 06 Dec 2025 12:34:33 +0000
Message-ID: <468399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468399
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libtree` builds and works on macos (at least in part), but the tests do not. In matrix chat it was suggested to use `clang-unwrapped` with `--target=` to create some `.so` files which could be tested.

I am willing to implement this; I have not yet scheduled the work, though.

Pinging @prusnak @rardiol as maintainers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468399
