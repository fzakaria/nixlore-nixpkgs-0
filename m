From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stirling-pdf: disable automatic updates
Date: Sat, 10 Jan 2026 16:24:27 +0000
Message-ID: <478764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478764
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2.0 the frontend is built using an NPM build that's wrapped into
the Gradle build. This requires additional work to make everything work
inside Nix' build sandbox.

Context: https://github.com/NixOS/nixpkgs/pull/465183#pullrequestreview-3647028893

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478764
base-commit: 6d4db03a6832a8fc15110c949b25fa6de9606b85
