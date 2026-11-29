From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] .github/labeler.yml: remove games rule
Date: Sun, 29 Nov 2026 21:40:56 +0000
Message-ID: <595241.patch.211e71b8fcab@nixpkgs.nixlore.dev>
In-Reply-To: <595241@nixpkgs.nixlore.dev>
References: <595241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595241/commits/211e71b8fcab8e243bd899492d2a183083bff13e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit b392ac69d2c536b79e6b00331981d3f505a65d26)
---
 .github/labeler.yml | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index b204093ab6dc..de8dcbdc30db 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -146,12 +146,6 @@
               - pkgs/build-support/flutter/*.nix
               - pkgs/development/compilers/flutter/**/*.nix
 
-"6.topic: games":
-  - any:
-      - changed-files:
-          - any-glob-to-any-file:
-              - pkgs/games/**/*
-
 "6.topic: GNOME":
   - any:
       - changed-files:
