From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpr: 1.2.0 -> 1.2.1
Date: Wed, 19 Aug 2026 16:15:23 +0000
Message-ID: <554355.patch.af61f64f3b51@nixpkgs.nixlore.dev>
In-Reply-To: <554355@nixpkgs.nixlore.dev>
References: <554355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554355/commits/af61f64f3b51b0d1905930005b4c2946783d09ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpr/package.nix b/pkgs/by-name/xp/xpr/package.nix
index 8a63eb0ebd0c..e393ed0ec582 100644
--- a/pkgs/by-name/xp/xpr/package.nix
+++ b/pkgs/by-name/xp/xpr/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xpr";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "xpr";
     tag = "xpr-${finalAttrs.version}";
-    hash = "sha256-q8WcQSzlAwbdIcXWyQjjHmvuqYa4k2e7O+VhShwBDUE=";
+    hash = "sha256-KAWQyVIkqa1zOVNjUAQl4zCqctNwaDLPO+LWE0QoIDk=";
   };
 
   strictDeps = true;
