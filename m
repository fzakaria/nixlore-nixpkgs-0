From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fix: `nixosTests.gitlab.runner` should test also on `aarch`.
Date: Fri, 26 Dec 2025 19:23:48 +0000
Message-ID: <474409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474409
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the `nixosTests.gitlab.runner` on `master` uses fixed container images hashes only for `x86_64-linux`, it would be
nice to also have it tested on `aarch`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474409
