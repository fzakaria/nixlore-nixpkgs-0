From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "maintainers/teams: add secshell"
Date: Sun, 11 Jan 2026 13:05:40 +0000
Message-ID: <479021.patch.47abe0a77f15@nixpkgs.nixlore.dev>
In-Reply-To: <479021@nixpkgs.nixlore.dev>
References: <479021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479021/commits/47abe0a77f156440cc70326a9e34abe0bd81ac64
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 32c8741a6998babf77238e2b65da1cb0809ce7d6.
---
 maintainers/team-list.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 999b2f068123..d69da5a02db9 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -882,15 +882,6 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
-  secshell = {
-    members = [
-      felbinger
-      juli0604
-    ];
-    scope = "Maintain packages and modules created by members of Secure Shell Networks.";
-    shortName = "secshell";
-  };
-
   stdenv = {
     enableFeatureFreezePing = true;
     github = "stdenv";
