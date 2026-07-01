From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github/labeler-no-sync: Remove `backport release-25.11`
Date: Wed, 01 Jul 2026 13:20:51 +0000
Message-ID: <537421.patch.f58c1e0012d4@nixpkgs.nixlore.dev>
In-Reply-To: <537421@nixpkgs.nixlore.dev>
References: <537421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537421/commits/f58c1e0012d4d0d30f9f5ea44b15259e4143652e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 25.11 is end-of-life.

(cherry picked from commit fd782901e5c4c00431c8cb423c411784fcebea77)
---
 .github/labeler-no-sync.yml | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 77d09a0ef8c0..88a2b267484a 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -22,17 +22,6 @@
               - doc/**/*
               - nixos/doc/**/*
 
-"backport release-25.11":
-  - all:
-      - changed-files:
-          - any-glob-to-any-file:
-              - .github/actions/**/*
-              - .github/workflows/*
-              - .github/labeler*.yml
-              - ci/**/*.*
-              - maintainers/github-teams.json
-      - base-branch: ['master']
-
 "backport release-26.05":
   - all:
       - changed-files:
