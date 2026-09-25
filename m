From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2: 2.4.240 -> 2.5.252
Date: Fri, 25 Sep 2026 00:05:12 +0000
Message-ID: <566682.patch.e7f4e32639ff@nixpkgs.nixlore.dev>
In-Reply-To: <566682@nixpkgs.nixlore.dev>
References: <566682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566682/commits/e7f4e32639ff5c0a7036ffadb4ca79f1d5acc516
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/h2/h2/package.nix b/pkgs/by-name/h2/h2/package.nix
index e213425d32cc..8bf8ba66fcb8 100644
--- a/pkgs/by-name/h2/h2/package.nix
+++ b/pkgs/by-name/h2/h2/package.nix
@@ -9,7 +9,7 @@
 
 maven.buildMavenPackage (finalAttrs: {
   pname = "h2";
-  version = "2.4.240";
+  version = "2.5.252";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ maven.buildMavenPackage (finalAttrs: {
     owner = "h2database";
     repo = "h2database";
     tag = "version-${finalAttrs.version}";
-    hash = "sha256-Cy6MoumJBhhcYT6dCHWeOfmhjGRkdNvSONdIiZaf6uU=";
+    hash = "sha256-5nzV5g5z9hxavJkOgf5Zi2j9/1iyXVGEluLwrplX2J4=";
   };
 
   mvnParameters = "-f h2/pom.xml";
