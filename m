From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gedit: 51.0 -> 51.1
Date: Wed, 25 Nov 2026 02:03:28 +0000
Message-ID: <592782.patch.117f819dff37@nixpkgs.nixlore.dev>
In-Reply-To: <592782@nixpkgs.nixlore.dev>
References: <592782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592782/commits/117f819dff37695ae6815ccd5214e9fda1f8159d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gedit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gedit/package.nix b/pkgs/by-name/ge/gedit/package.nix
index 1c6a9d6fca46..7c90992f8f2f 100644
--- a/pkgs/by-name/ge/gedit/package.nix
+++ b/pkgs/by-name/ge/gedit/package.nix
@@ -28,7 +28,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gedit";
-  version = "51.0";
+  version = "51.1";
 
   outputs = [
     "out"
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "gedit";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-8O4FPIxyzqq2GqUX6RFYsDkwKCCwq2boXL0VDq+UZnI=";
+    hash = "sha256-EhzOrezw8HF0dK2ec/QlejbEchTLg/kQskMb0Hgc45g=";
   };
 
   patches = [
