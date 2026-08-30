From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tango-cpp: 10.3.2 -> 10.3.3
Date: Sun, 30 Aug 2026 00:42:15 +0000
Message-ID: <557862.patch.5861fe3d3ca0@nixpkgs.nixlore.dev>
In-Reply-To: <557862@nixpkgs.nixlore.dev>
References: <557862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557862/commits/5861fe3d3ca0605d6f611da7431d94f3fc303c64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tango-cpp/package.nix b/pkgs/by-name/ta/tango-cpp/package.nix
index 841e93798e5d..04e942f66b5b 100644
--- a/pkgs/by-name/ta/tango-cpp/package.nix
+++ b/pkgs/by-name/ta/tango-cpp/package.nix
@@ -16,14 +16,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tango-cpp";
-  version = "10.3.2";
+  version = "10.3.3";
 
   src = fetchFromGitLab {
     owner = "tango-controls";
     repo = "cppTango";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-hs8SvcTsO0tmGwBmtyzmqQEFIDwvFGOiQpzOMwJHWfM=";
+    hash = "sha256-hiJHnv6H4IAW1tUVX2Oux6TleaZBI/+0mZMiKSkM4fA=";
   };
 
   nativeBuildInputs = [
