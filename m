From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] .github/labeler.yml: remove games rule
Date: Sun, 29 Nov 2026 16:14:29 +0000
Message-ID: <595104.patch.b392ac69d2c5@nixpkgs.nixlore.dev>
In-Reply-To: <595104@nixpkgs.nixlore.dev>
References: <595104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595104/commits/b392ac69d2c536b79e6b00331981d3f505a65d26
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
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
