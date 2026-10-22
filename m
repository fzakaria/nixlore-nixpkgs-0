From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gedit: 50.0 -> 51.0
Date: Thu, 22 Oct 2026 18:18:18 +0000
Message-ID: <577486.patch.a9a72ee1109c@nixpkgs.nixlore.dev>
In-Reply-To: <577486@nixpkgs.nixlore.dev>
References: <577486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577486/commits/a9a72ee1109cc1ffd189cd43d47e7c2ed8290802
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gedit/gedit/-/compare/50.0...51.0
---
 pkgs/by-name/ge/gedit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gedit/package.nix b/pkgs/by-name/ge/gedit/package.nix
index e9902f20413a..1c6a9d6fca46 100644
--- a/pkgs/by-name/ge/gedit/package.nix
+++ b/pkgs/by-name/ge/gedit/package.nix
@@ -28,7 +28,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gedit";
-  version = "50.0";
+  version = "51.0";
 
   outputs = [
     "out"
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "gedit";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-UkKd1H7twf9r9Jf5Cx6br/8lVT2F2O9U5jR2Ihom0ZA=";
+    hash = "sha256-8O4FPIxyzqq2GqUX6RFYsDkwKCCwq2boXL0VDq+UZnI=";
   };
 
   patches = [
