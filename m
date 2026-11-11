From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 19.5.3 -> 19.5.4
Date: Wed, 11 Nov 2026 07:52:43 +0000
Message-ID: <586597.patch.0ca6b217fb38@nixpkgs.nixlore.dev>
In-Reply-To: <586597@nixpkgs.nixlore.dev>
References: <586597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586597/commits/0ca6b217fb3844dcc936b9b361b52eda4afb28ef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-5-4-released

(cherry picked from commit 1351a40f76f203fe12239d02d44cf9f5c9484333)
---
 pkgs/by-name/gi/gitaly/git-data.json               |  6 +++---
 pkgs/by-name/gi/gitaly/package.nix                 |  6 +++---
 pkgs/by-name/gi/gitlab-pages/package.nix           |  4 ++--
 pkgs/by-name/gi/gitlab/data.json                   | 14 +++++++-------
 .../by-name/gi/gitlab/gitlab-workhorse/default.nix |  2 +-
 5 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gi/gitaly/git-data.json b/pkgs/by-name/gi/gitaly/git-data.json
index 95afa028ec36..c0e6edcc8b44 100644
--- a/pkgs/by-name/gi/gitaly/git-data.json
+++ b/pkgs/by-name/gi/gitaly/git-data.json
@@ -1,5 +1,5 @@
 {
-  "version": "2.55.0-rc1-02bb39c5",
-  "rev": "02bb39c5cbca65a4817854477cc3e1c31ea28c49",
-  "hash": "sha256-qzGpl40fzX4VXkZfqHlb8eubx0iMqbV3tNxwB6gczRY="
+  "version": "2.54.1-9914fdad",
+  "rev": "9914fdad1cfbce6930287ff51f19dc044e3d8dc5",
+  "hash": "sha256-pUVuR9o3PwtmZ/289kBT42d9jXOX+n0uy3nKTnWhZFU="
 }
diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index d5c5038241da..7b57245d82b0 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "19.5.3";
+  version = "19.5.4";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,10 +21,10 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-a9bOQMHxHB6BmBXMEN2b80+vs/7Z8saZ/B5ismWBl5k=";
+      hash = "sha256-BLxEVHKmHR2yM/LoHK8o33IwfFsb5niy1SKJwI8UYhA=";
     };
 
-    vendorHash = "sha256-IBO4wW8GqjeLHPHfqVIOHHayHLqETVk8Lqe1COlI7qk=";
+    vendorHash = "sha256-oQwSX0FZ38ahGoaPf3cEL/lkkbXictNP4ZK0AEojfjY=";
 
     ldflags = [
       "-X ${gitaly_package}/internal/version.version=${version}"
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index 99c57aafc514..35da096b2ceb 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-pages";
-  version = "19.5.3";
+  version = "19.5.4";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MaJclshIPop9+EXWhqsG583yWIjQNhPjYgaJVgs4v6Q=";
+    hash = "sha256-rAjg3jNT93lt981zI6lXA167ZyHNRUMsm3PpfnefFII=";
   };
 
   vendorHash = "sha256-oOTts4+u+bGGldUtXofoSqUY1XjLb+TjrsIL5tDNeic=";
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index 73e663f11f72..aa747710e6bb 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "19.5.3",
-  "repo_hash": "sha256-/nRiHbQKK8Ih7kkj+sZ9yxKfVfbjUmK1m7XtAtBC+/c=",
+  "version": "19.5.4",
+  "repo_hash": "sha256-uxn4WleWuaLbfdnY6cUFBs49W2Pyt5nVGojTrWpZA3c=",
   "yarn_hash": "sha256-Rr5LDzycTsW/zBlk3esuzPnHeK42KcK4ZIFGY/n2bt0=",
   "frontend_islands_yarn_hash": "sha256-EvGQin+5DqqIgM36jlVkVI49WcJzVvceYnkSS9ybfcY=",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v19.5.3-ee",
+  "rev": "v19.5.4-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "19.5.3",
-    "GITLAB_KAS_VERSION": "19.5.3",
-    "GITLAB_PAGES_VERSION": "19.5.3",
+    "GITALY_SERVER_VERSION": "19.5.4",
+    "GITLAB_KAS_VERSION": "19.5.4",
+    "GITLAB_PAGES_VERSION": "19.5.4",
     "GITLAB_SHELL_VERSION": "14.58.0",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.17",
-    "GITLAB_WORKHORSE_VERSION": "19.5.3"
+    "GITLAB_WORKHORSE_VERSION": "19.5.4"
   }
 }
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index 64a21a1df61c..5ffb66e337c7 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule (finalAttrs: {
   pname = "gitlab-workhorse";
 
-  version = "19.5.3";
+  version = "19.5.4";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
