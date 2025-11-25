From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler-no-sync: remove release-25.05 label for CI stuff
Date: Tue, 25 Nov 2025 10:26:34 +0000
Message-ID: <464874.patch.ce4902636401@nixpkgs.nixlore.dev>
In-Reply-To: <464874@nixpkgs.nixlore.dev>
References: <464874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464874/commits/ce4902636401ee19aa154250ae3c914b6bb5f8ef
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done via master directly now.
---
 .github/labeler-no-sync.yml | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 99d1b85c3c7b..ccce20241368 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -22,13 +22,4 @@
               - doc/**/*
               - nixos/doc/**/*
 
-"backport release-25.05":
-  - any:
-      - changed-files:
-          - any-glob-to-any-file:
-              - .github/actions/*
-              - .github/workflows/*
-              - ci/**/*.*
-              - maintainers/github-teams.json
-
 # keep-sorted end
