From: "OptimoSupreme" <OptimoSupreme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] gnomeExtensions.impatience: 0.5.3-unstable-2025-10-06 -> 0.5.3-unstable-2026-03-11
Date: Mon, 12 Oct 2026 19:56:51 +0000
Message-ID: <573338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573338
X-GitHub-Login: OptimoSupreme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of 378aa2aeaa8dbfee7be15de8815238c0294de583 (#543561) to release-26.05.

release-26.05 ships GNOME 50, but the manually packaged `gnomeExtensions.impatience` still points at the 2025-10-06 revision whose metadata lists shell-version 45 to 49, so the extension refuses to load. The 2026-03-11 revision adds "50".

Tested: `nix-build -A gnomeExtensions.impatience` on release-26.05; the built metadata.json lists shell-version 45 to 50.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573338
base-commit: 0234eb19ea6ffd512b47854b8ba5ce561c37137f
