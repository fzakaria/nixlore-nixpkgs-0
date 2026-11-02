From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] gitlab: 19.5.1 -> 19.5.3
Date: Mon, 02 Nov 2026 13:11:31 +0000
Message-ID: <582228.patch.d93b5788b70d@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/d93b5788b70d3eb41f62f6a0a08aaa5e021ebae2
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/gitlab-org/gitlab/-/blob/v19.5.3-ee/CHANGELOG.md

(cherry picked from commit 830ee12f3b8a17fb135e5ac0d9c652b0f9ecdc07)
---
 pkgs/by-name/gi/gitaly/package.nix                 |  4 ++--
 pkgs/by-name/gi/gitlab-pages/package.nix           |  4 ++--
 pkgs/by-name/gi/gitlab/data.json                   | 14 +++++++-------
 .../by-name/gi/gitlab/gitlab-workhorse/default.nix |  2 +-
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index c115cf9d6f18..d5c5038241da 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "19.5.1";
+  version = "19.5.3";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,7 +21,7 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-wJRz3FtEfYIRmvXPD8NlcO3AVhxCR/zAK7yTEZ4yQnw=";
+      hash = "sha256-a9bOQMHxHB6BmBXMEN2b80+vs/7Z8saZ/B5ismWBl5k=";
     };
 
     vendorHash = "sha256-IBO4wW8GqjeLHPHfqVIOHHayHLqETVk8Lqe1COlI7qk=";
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index 9dd30996c323..99c57aafc514 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-pages";
-  version = "19.5.1";
+  version = "19.5.3";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GIKcKFAuxwEoQXzve2L8snDwo7sIvIq+a4LcNz0bx28=";
+    hash = "sha256-MaJclshIPop9+EXWhqsG583yWIjQNhPjYgaJVgs4v6Q=";
   };
 
   vendorHash = "sha256-oOTts4+u+bGGldUtXofoSqUY1XjLb+TjrsIL5tDNeic=";
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index e8604b21af94..73e663f11f72 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "19.5.1",
-  "repo_hash": "sha256-6rCm2P2Mc2TcO2AZPc4OIgQDTOl/agfMF6qke8FY+jE=",
+  "version": "19.5.3",
+  "repo_hash": "sha256-/nRiHbQKK8Ih7kkj+sZ9yxKfVfbjUmK1m7XtAtBC+/c=",
   "yarn_hash": "sha256-Rr5LDzycTsW/zBlk3esuzPnHeK42KcK4ZIFGY/n2bt0=",
   "frontend_islands_yarn_hash": "sha256-EvGQin+5DqqIgM36jlVkVI49WcJzVvceYnkSS9ybfcY=",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v19.5.1-ee",
+  "rev": "v19.5.3-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "19.5.1",
-    "GITLAB_KAS_VERSION": "19.5.1",
-    "GITLAB_PAGES_VERSION": "19.5.1",
+    "GITALY_SERVER_VERSION": "19.5.3",
+    "GITLAB_KAS_VERSION": "19.5.3",
+    "GITLAB_PAGES_VERSION": "19.5.3",
     "GITLAB_SHELL_VERSION": "14.58.0",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.17",
-    "GITLAB_WORKHORSE_VERSION": "19.5.1"
+    "GITLAB_WORKHORSE_VERSION": "19.5.3"
   }
 }
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index 46e2e718dc72..64a21a1df61c 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule (finalAttrs: {
   pname = "gitlab-workhorse";
 
-  version = "19.5.1";
+  version = "19.5.3";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
