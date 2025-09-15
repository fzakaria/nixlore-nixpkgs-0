From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [25.05] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Mon, 15 Sep 2025 15:32:11 +0000
Message-ID: <443191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443191
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #439255

Conflict in the simple nixos test, because it was still using the old `import ./make-test-python.nix` etc. on stable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/443191
base-commit: 7ff837017c3b82bd3671932599a119d7bc672ff0
