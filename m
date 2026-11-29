From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] .github/labeler.yml: remove games rule
Date: Sun, 29 Nov 2026 21:40:48 +0000
Message-ID: <595240.patch.61c5e39f881e@nixpkgs.nixlore.dev>
In-Reply-To: <595240@nixpkgs.nixlore.dev>
References: <595240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595240/commits/61c5e39f881e565223d57cafcf1b4c88f9f97fad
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
index 266204e88ab5..483cfb6008d9 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -154,12 +154,6 @@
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
