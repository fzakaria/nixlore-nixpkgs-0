From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsidplayfp: 3.1.2 -> 3.2.0
Date: Mon, 07 Dec 2026 09:09:26 +0000
Message-ID: <598664.patch.da893c9c932e@nixpkgs.nixlore.dev>
In-Reply-To: <598664@nixpkgs.nixlore.dev>
References: <598664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598664/commits/da893c9c932e2332baf91cdc9c10a5b480c2e02e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsidplayfp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
index 9f3e0695f73e..68318da53370 100644
--- a/pkgs/by-name/li/libsidplayfp/package.nix
+++ b/pkgs/by-name/li/libsidplayfp/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsidplayfp";
-  version = "3.1.2";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "libsidplayfp";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-j5Cm/tBjzcN/NiRuh02xLcwjbO3ER8Rvd4leQA8xIEI=";
+    hash = "sha256-dzzcpnrrxxSvdKzpBnJbfHwbsqs/v60k7O1WvZlnofA=";
   };
 
   outputs = [
