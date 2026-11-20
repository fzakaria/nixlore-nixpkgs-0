From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 19.5.6 -> 19.5.8
Date: Fri, 20 Nov 2026 13:31:51 +0000
Message-ID: <590861.patch.4d4e9e6938b4@nixpkgs.nixlore.dev>
In-Reply-To: <590861@nixpkgs.nixlore.dev>
References: <590861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590861/commits/4d4e9e6938b4ed4190b3c5880762f4885dac2b17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/gitlab-org/gitlab/-/blob/v19.5.8-ee/CHANGELOG.md

(cherry picked from commit 533998b0a2d6e473efa5deb7e63c44021d3e50cf)
---
 pkgs/by-name/gi/gitaly/package.nix                 |  4 ++--
 pkgs/by-name/gi/gitlab-pages/package.nix           |  4 ++--
 pkgs/by-name/gi/gitlab/data.json                   | 14 +++++++-------
 .../by-name/gi/gitlab/gitlab-workhorse/default.nix |  2 +-
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index 1f24c140fcc2..1bc02f361dce 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "19.5.6";
+  version = "19.5.8";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,7 +21,7 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-4g549XClJKdikzOv/WXylbTrouKmgIQdeVlAw5nKimg=";
+      hash = "sha256-0k3Ga8ZMTpuB5gx2KyaXk3ZoT0OAUVDlI+UWlL3cr1Q=";
     };
 
     vendorHash = "sha256-oQwSX0FZ38ahGoaPf3cEL/lkkbXictNP4ZK0AEojfjY=";
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index f9e0331c409c..7824b2a74e18 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-pages";
-  version = "19.5.6";
+  version = "19.5.8";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-V3LMq/VoWWZ4pOcjeyW/nwFcADMH2lz2EkDJMHslV/0=";
+    hash = "sha256-3nn0cx9N8Odj+i/3jgS4D4siPtWcyOLjx21/sRbl3qM=";
   };
 
   vendorHash = "sha256-oOTts4+u+bGGldUtXofoSqUY1XjLb+TjrsIL5tDNeic=";
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index 9d4216e9a437..0db737e9601b 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "19.5.6",
-  "repo_hash": "sha256-a1UGSskgGHQ+0Ubtk2qrUaRQVwBjklb7is/NtjGTwNs=",
+  "version": "19.5.8",
+  "repo_hash": "sha256-naarTV13suUljwAfwqMq0d0xpdD1+kDfsOiDgEwyPeg=",
   "yarn_hash": "sha256-Rr5LDzycTsW/zBlk3esuzPnHeK42KcK4ZIFGY/n2bt0=",
   "frontend_islands_yarn_hash": "sha256-EvGQin+5DqqIgM36jlVkVI49WcJzVvceYnkSS9ybfcY=",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v19.5.6-ee",
+  "rev": "v19.5.8-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "19.5.6",
-    "GITLAB_KAS_VERSION": "19.5.6",
-    "GITLAB_PAGES_VERSION": "19.5.6",
+    "GITALY_SERVER_VERSION": "19.5.8",
+    "GITLAB_KAS_VERSION": "19.5.8",
+    "GITLAB_PAGES_VERSION": "19.5.8",
     "GITLAB_SHELL_VERSION": "14.58.0",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.17",
-    "GITLAB_WORKHORSE_VERSION": "19.5.6"
+    "GITLAB_WORKHORSE_VERSION": "19.5.8"
   }
 }
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index 0389ceb1d3ce..beb48a66c493 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule (finalAttrs: {
   pname = "gitlab-workhorse";
 
-  version = "19.5.6";
+  version = "19.5.8";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
