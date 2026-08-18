From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opensfm: 0.5.1-unstable-2026-07-13 -> 0.5.1-unstable-2026-08-17
Date: Tue, 18 Aug 2026 18:18:45 +0000
Message-ID: <554006.patch.3bcbdbed0ff2@nixpkgs.nixlore.dev>
In-Reply-To: <554006@nixpkgs.nixlore.dev>
References: <554006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554006/commits/3bcbdbed0ff27b004cac5288dd7a2b9e25de721d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensfm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index ce6e1ae10513..f369ea5339a2 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -53,15 +53,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opensfm";
-  version = "0.5.1-unstable-2026-07-13";
+  version = "0.5.1-unstable-2026-08-17";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mapillary";
     repo = "OpenSfM";
-    rev = "238744cdf3b5d50149c50d136a87f7fea25ad5cd";
-    hash = "sha256-3T9wjuuN5AjM/MtSo3xGoHJcvXOI8Keyxcqv7BQavlw=";
+    rev = "36034bb0939fced472b6173d93a4d9bddb570fc0";
+    hash = "sha256-Au8rf2gmm7abpFmYZ9zBBmVMfMZE+k3K2ngDZ2g8ojY=";
   };
 
   patches = [
