From: "aware70" <7832566+aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cabinpkg: fix build with fmt_11 pin
Date: Fri, 14 Nov 2025 20:11:23 +0000
Message-ID: <461689.patch.12996966e832@nixpkgs.nixlore.dev>
In-Reply-To: <461689@nixpkgs.nixlore.dev>
References: <461689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461689/commits/12996966e832f8535b444a6006147ec654340621
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cabinpkg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cabinpkg/package.nix b/pkgs/by-name/ca/cabinpkg/package.nix
index 472d56fd7615..74167a55ccdf 100644
--- a/pkgs/by-name/ca/cabinpkg/package.nix
+++ b/pkgs/by-name/ca/cabinpkg/package.nix
@@ -5,7 +5,7 @@
   onetbb,
   libgit2,
   curl,
-  fmt,
+  fmt_11,
   nlohmann_json,
   pkg-config,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libgit2
-    fmt
+    fmt_11
     onetbb
     nlohmann_json
     curl
