From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tango-cpp: 10.3.3 -> 10.3.4.1
Date: Sun, 04 Oct 2026 01:12:50 +0000
Message-ID: <570013.patch.c35244dd8da0@nixpkgs.nixlore.dev>
In-Reply-To: <570013@nixpkgs.nixlore.dev>
References: <570013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570013/commits/c35244dd8da046c9a505417c9283c98a9071751a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tango-cpp/package.nix b/pkgs/by-name/ta/tango-cpp/package.nix
index 04e942f66b5b..f6da0bf01c50 100644
--- a/pkgs/by-name/ta/tango-cpp/package.nix
+++ b/pkgs/by-name/ta/tango-cpp/package.nix
@@ -16,14 +16,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tango-cpp";
-  version = "10.3.3";
+  version = "10.3.4.1";
 
   src = fetchFromGitLab {
     owner = "tango-controls";
     repo = "cppTango";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-hiJHnv6H4IAW1tUVX2Oux6TleaZBI/+0mZMiKSkM4fA=";
+    hash = "sha256-bxP3UH2efUyrOSIHs5SgXWsm+ZvL1lUVJeYxUZT92GQ=";
   };
 
   nativeBuildInputs = [
