From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xviewer: 3.4.19 -> 3.4.20
Date: Fri, 04 Dec 2026 09:00:34 +0000
Message-ID: <597422.patch.6c0ccb640a1d@nixpkgs.nixlore.dev>
In-Reply-To: <597422@nixpkgs.nixlore.dev>
References: <597422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597422/commits/6c0ccb640a1dcb0771fc662de311d337f5bd8c49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xviewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xv/xviewer/package.nix b/pkgs/by-name/xv/xviewer/package.nix
index a5060fa90ee7..1634261597ea 100644
--- a/pkgs/by-name/xv/xviewer/package.nix
+++ b/pkgs/by-name/xv/xviewer/package.nix
@@ -34,13 +34,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xviewer";
-  version = "3.4.19";
+  version = "3.4.20";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xviewer";
     rev = finalAttrs.version;
-    hash = "sha256-lwXfhB3yPt2oxSbnmfXbgXLbfEKru6QYpheS42m8H3s=";
+    hash = "sha256-UrRMKfgegHKSjTrpiNLuAsP0X/s60bIm9qUGPE7IQ6Q=";
   };
 
   nativeBuildInputs = [
