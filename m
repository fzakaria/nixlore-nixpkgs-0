From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-7_0: 7.0.28 -> 7.0.30
Date: Thu, 12 Feb 2026 19:59:13 +0000
Message-ID: <489901.patch.8b287cc6781f@nixpkgs.nixlore.dev>
In-Reply-To: <489901@nixpkgs.nixlore.dev>
References: <489901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489901/commits/8b287cc6781f2bf64533874dcd25e74b9c49c4b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://www.mongodb.com/docs/manual/release-notes/7.0-changelog/#7.0.30-changelog

Fixes: CVE-2026-25611
Fixes: CVE-2026-25612
Fixes: CVE-2026-1847
Fixes: CVE-2026-1848
Fixes: CVE-2026-25610
Fixes: CVE-2026-25609
Fixes: CVE-2026-1849
Fixes: CVE-2026-25613
(cherry picked from commit 9a3944cd1f9940b090bc62595190bb8722196f66)
---
 pkgs/servers/nosql/mongodb/7.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
index 5cdd476155a5..ade835d7c432 100644
--- a/pkgs/servers/nosql/mongodb/7.0.nix
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -21,8 +21,8 @@ let
 in
 buildMongoDB {
   inherit avxSupport;
-  version = "7.0.28";
-  hash = "sha256-28IouDQ+uzRoUm+PvESFkX1oz0dbFURd7JMsI7orYsc=";
+  version = "7.0.30";
+  hash = "sha256-z0stPphy9EliDkanlDCHJ+ck3p1gUTMQ83uOW7kvlmI=";
   patches = [
     # ModuleNotFoundError: No module named 'mongo_tooling_metrics':
     # NameError: name 'SConsToolingMetrics' is not defined:
