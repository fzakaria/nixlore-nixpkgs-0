From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-7_0: 7.0.43 -> 7.0.45
Date: Sat, 17 Oct 2026 22:13:46 +0000
Message-ID: <575422.patch.60e06bfc9252@nixpkgs.nixlore.dev>
In-Reply-To: <575422@nixpkgs.nixlore.dev>
References: <575422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575422/commits/60e06bfc9252e6154ceaa8af2f41b19d7c861a71
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mongodb.com/docs/manual/release-notes/7.0-changelog/#7045-changelog

Fixes: CVE-2026-96297
Fixes: CVE-2026-103965
(cherry picked from commit cd8156b96be8f1ba9086ff8a752ef0b6a24905ad)
---
 pkgs/servers/nosql/mongodb/7.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
index 0f9b5cc1ed15..5099223e228b 100644
--- a/pkgs/servers/nosql/mongodb/7.0.nix
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -21,8 +21,8 @@ let
 in
 buildMongoDB {
   inherit avxSupport;
-  version = "7.0.43";
-  hash = "sha256-NPFMX3FpuQjEyQgSvP3YF/UvmXGe34eMAuXAAUj9pso=";
+  version = "7.0.45";
+  hash = "sha256-0gpJc+PSfb+hh8/rDetfP1KFqOQHmCF27LRmdmjSOp0=";
   patches = [
     # ModuleNotFoundError: No module named 'mongo_tooling_metrics':
     # NameError: name 'SConsToolingMetrics' is not defined:
