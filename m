From: "Sejder" <Sejder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] glances: 4.5.6 -> 4.5.9
Date: Sat, 14 Nov 2026 07:59:42 +0000
Message-ID: <588011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588011
X-GitHub-Login: Sejder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #587533.

#585515 marked python-jose insecure on 26.05 too, so `glances` and `services.glances` no longer evaluate here. 4.5.9 replaces it with PyJWT. Cherry-picked with `-x`; the only conflict was the version/hash lines, since 4.5.6 and 4.5.7 were never backported.

Prepared with Claude Code (claude-opus-5-5), reviewed and tested by me: built on x86_64-linux with tests, and `nixosTests.glances` passes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588011
base-commit: e54caa9e0840875d7ba9bfa6d0d048677cc191b4
