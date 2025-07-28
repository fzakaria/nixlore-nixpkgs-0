From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pam: replace deprecated lastlog with lastlog2
Date: Mon, 28 Jul 2025 12:39:23 +0000
Message-ID: <429075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429075
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of pam 1.5.3, lastlog is considered deprecated (see also https://github.com/NixOS/nixpkgs/pull/267447 and https://github.com/NixOS/nixpkgs/pull/281182).

PR https://github.com/NixOS/nixpkgs/pull/282337 attempted to make this switch, but was ultimately closed as `lastlog2` was being integrated into `util-linux`. Our `util-linux` is now at version 2.41, and the `lastlog` deprecation resurfaced in https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2236166968.

We should consider doing this switch, potentially using the old PR as a base (but using `util-linux` package instead of a dedicated `lastlog2` package).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429075
