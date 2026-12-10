From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 19.5.9 -> 19.5.10
Date: Thu, 10 Dec 2026 09:19:12 +0000
Message-ID: <600248.patch.4abe19ca429c@nixpkgs.nixlore.dev>
In-Reply-To: <600248@nixpkgs.nixlore.dev>
References: <600248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600248/commits/4abe19ca429c41d94480e80bc0043641223a408c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-6-3-released

(cherry picked from commit 7571e59a4e5759387461d6ae7e848ad8754f465f)
---
 pkgs/by-name/gi/gitaly/package.nix                 |  4 ++--
 pkgs/by-name/gi/gitlab-pages/package.nix           |  4 ++--
 pkgs/by-name/gi/gitlab/data.json                   | 14 +++++++-------
 .../by-name/gi/gitlab/gitlab-workhorse/default.nix |  2 +-
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index e849f12404d8..be858ad61c4d 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "19.5.9";
+  version = "19.5.10";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,7 +21,7 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-DTG/Oqu/SX6Bvd+vqGIUwYHf5eKHnp8J+0mhAArdPO0=";
+      hash = "sha256-pWhtcruUdwVJ70NCd2hFUQZWTXflag0q9erMbiTC68A=";
     };
 
     vendorHash = "sha256-oQwSX0FZ38ahGoaPf3cEL/lkkbXictNP4ZK0AEojfjY=";
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index d429d43465df..e833a49ff671 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-pages";
-  version = "19.5.9";
+  version = "19.5.10";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-REYTnNZHULLMury+Q8nJPL8ObLStl4mdperran8fHzY=";
+    hash = "sha256-CGkzuQpmxlf9uq6hU3ztPS8n5M93d8XDVHDjGScjEVA=";
   };
 
   vendorHash = "sha256-oOTts4+u+bGGldUtXofoSqUY1XjLb+TjrsIL5tDNeic=";
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index 82bafcabcfe3..32c5d0c03475 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "19.5.9",
-  "repo_hash": "sha256-acVbWIRhxxqvwBIlHvbiHzoo1/ftZqDcECcoe1DXLs0=",
+  "version": "19.5.10",
+  "repo_hash": "sha256-pYtVNFZjMdYUvPfJupr4PLDWXb8NhxpFCiBCLCCw8cQ=",
   "yarn_hash": "sha256-Rr5LDzycTsW/zBlk3esuzPnHeK42KcK4ZIFGY/n2bt0=",
   "frontend_islands_yarn_hash": "sha256-EvGQin+5DqqIgM36jlVkVI49WcJzVvceYnkSS9ybfcY=",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v19.5.9-ee",
+  "rev": "v19.5.10-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "19.5.9",
-    "GITLAB_KAS_VERSION": "19.5.9",
-    "GITLAB_PAGES_VERSION": "19.5.9",
+    "GITALY_SERVER_VERSION": "19.5.10",
+    "GITLAB_KAS_VERSION": "19.5.10",
+    "GITLAB_PAGES_VERSION": "19.5.10",
     "GITLAB_SHELL_VERSION": "14.58.0",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.17",
-    "GITLAB_WORKHORSE_VERSION": "19.5.9"
+    "GITLAB_WORKHORSE_VERSION": "19.5.10"
   }
 }
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index 4a0068f24ee8..2e9c133668d9 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule (finalAttrs: {
   pname = "gitlab-workhorse";
 
-  version = "19.5.9";
+  version = "19.5.10";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
