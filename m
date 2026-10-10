From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httplib: 0.58.0 -> 0.66.0
Date: Sat, 10 Oct 2026 02:58:34 +0000
Message-ID: <572331.patch.04d795c62ed5@nixpkgs.nixlore.dev>
In-Reply-To: <572331@nixpkgs.nixlore.dev>
References: <572331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572331/commits/04d795c62ed52166cb3c74ebd457c6a9280c11e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httplib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/httplib/package.nix b/pkgs/by-name/ht/httplib/package.nix
index 53e833888327..1b64d3b06a12 100644
--- a/pkgs/by-name/ht/httplib/package.nix
+++ b/pkgs/by-name/ht/httplib/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "httplib";
-  version = "0.58.0";
+  version = "0.66.0";
 
   src = fetchFromGitHub {
     owner = "yhirose";
     repo = "cpp-httplib";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-FMWqkFolKr+piiu2kekFQlrddEWyunoyXYDWKn26jaw=";
+    hash = "sha256-bEO91gji14uiRmCGbxiUy0fv4WVxqhSR0Ql1rAp83ro=";
   };
 
   nativeBuildInputs = [
