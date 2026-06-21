From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-7_0: 7.0.34 -> 7.0.37
Date: Sun, 21 Jun 2026 19:23:19 +0000
Message-ID: <533999.patch.c49840574212@nixpkgs.nixlore.dev>
In-Reply-To: <533999@nixpkgs.nixlore.dev>
References: <533999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533999/commits/c49840574212f794900e40b701005aaa3448a1c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mongodb.com/docs/manual/release-notes/7.0-changelog/

Fixes: CVE-2026-9741
Fixes: CVE-2026-9746
Fixes: CVE-2026-9747
Fixes: CVE-2026-9748
Fixes: CVE-2026-9749
Fixes: CVE-2026-9750
Fixes: CVE-2026-9751
Fixes: CVE-2026-9752
Fixes: CVE-2026-9753
Fixes: CVE-2026-9740
Fixes: CVE-2026-11933
(cherry picked from commit a6c97676a9a8a4ef1fa8b9414ffb88dd33f3bf25)
---
 pkgs/servers/nosql/mongodb/7.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
index ce62a058ec82..3104b048a6e8 100644
--- a/pkgs/servers/nosql/mongodb/7.0.nix
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -21,8 +21,8 @@ let
 in
 buildMongoDB {
   inherit avxSupport;
-  version = "7.0.34";
-  hash = "sha256-T6TvgDf8LfOb/Licf1Z4mTxPrRjUypU9ytw9DthqGfM=";
+  version = "7.0.37";
+  hash = "sha256-oDBNZTeM3UkXIfhG9IHnZYECVq4+n7pLUtYa8a5ki7E=";
   patches = [
     # ModuleNotFoundError: No module named 'mongo_tooling_metrics':
     # NameError: name 'SConsToolingMetrics' is not defined:
