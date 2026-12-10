From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdlib: 1.8.71 -> 1.8.72
Date: Thu, 10 Dec 2026 21:21:29 +0000
Message-ID: <600504.patch.e4e537057a14@nixpkgs.nixlore.dev>
In-Reply-To: <600504@nixpkgs.nixlore.dev>
References: <600504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600504/commits/e4e537057a1483106e7d1eab3aa9091274f2c288
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdlib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/td/tdlib/package.nix b/pkgs/by-name/td/tdlib/package.nix
index ebe861fa98e3..0d1179e3464c 100644
--- a/pkgs/by-name/td/tdlib/package.nix
+++ b/pkgs/by-name/td/tdlib/package.nix
@@ -38,7 +38,7 @@ in
 
 stdenv.mkDerivation {
   pname = if tde2eOnly then "tde2e" else "tdlib";
-  version = "1.8.71";
+  version = "1.8.72";
 
   src = fetchFromGitHub {
     owner = "tdlib";
@@ -47,8 +47,8 @@ stdenv.mkDerivation {
     # The tdlib authors do not set tags for minor versions, but
     # external programs depending on tdlib constrain the minor
     # version, hence we set a specific commit with a known version.
-    rev = "f10611ee1f03f91ddae8185483a1ccfd3d664668";
-    hash = "sha256-pxeRye4LBvpkaRALHEgHPxgeYwzKnUnLqWx4Iv7Ip1g=";
+    rev = "13dc0eb1222c037858df722cb0141ec436bb23b2";
+    hash = "sha256-ZdvyS5b1jxpi56SM/2I7t34msRjh/UC5fwMLO0M756U=";
   };
 
   buildInputs = [
