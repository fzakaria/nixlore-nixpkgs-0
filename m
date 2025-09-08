From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nh: 4.1.2 -> 4.2.0
Date: Mon, 08 Sep 2025 18:07:15 +0000
Message-ID: <441268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441268
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New NH version, we're so back.

- [Changelog](https://github.com/nix-community/nh/blob/master/CHANGELOG.md#420)
- [Diff](https://github.com/nix-community/nh/compare/v4.1.2...v4.2.0)

Drops the nvd dependency in favor of [dix](https://github.com/faukah/dix), a Rust crate that we use for a near 100% increase in diffing speed. I've also added *manpages* to nh, which are available in this release and reflected in the package change :')

---
GitHub: https://github.com/NixOS/nixpkgs/pull/441268
base-commit: 6c3b3ba6b3b15ef785df74df421020c6c6bc534f
