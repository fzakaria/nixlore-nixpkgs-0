From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crengine-ng: 0.9.13 -> 0.9.15
Date: Sat, 10 Oct 2026 12:47:40 +0000
Message-ID: <572476.patch.8e8211810f4d@nixpkgs.nixlore.dev>
In-Reply-To: <572476@nixpkgs.nixlore.dev>
References: <572476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572476/commits/8e8211810f4d91c2e9bc15d769d800a295dc274f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crengine-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crengine-ng/package.nix b/pkgs/by-name/cr/crengine-ng/package.nix
index d2f785ddf280..666adac854f8 100644
--- a/pkgs/by-name/cr/crengine-ng/package.nix
+++ b/pkgs/by-name/cr/crengine-ng/package.nix
@@ -17,13 +17,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "crengine-ng";
-  version = "0.9.13";
+  version = "0.9.15";
 
   src = fetchFromGitLab {
     owner = "coolreader-ng";
     repo = "crengine-ng";
     tag = finalAttrs.version;
-    hash = "sha256-0/exAqEs//tUlGpiBqeKkZ4LJeY7u0W4j4V9G5lL5cg=";
+    hash = "sha256-f9C9d8BDIX7EBeZfjxbd1QstPIe58JlkpbstWYUb1hI=";
   };
 
   nativeBuildInputs = [
