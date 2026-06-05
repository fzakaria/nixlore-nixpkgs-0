From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poedit: 3.9 -> 3.9.1
Date: Fri, 05 Jun 2026 16:45:00 +0000
Message-ID: <528495.patch.5c747b5f78de@nixpkgs.nixlore.dev>
In-Reply-To: <528495@nixpkgs.nixlore.dev>
References: <528495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528495/commits/5c747b5f78de475e1a27f43bb8dd9e64446794f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poedit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poedit/package.nix b/pkgs/by-name/po/poedit/package.nix
index c105a1fb63b5..10c4574b2ec1 100644
--- a/pkgs/by-name/po/poedit/package.nix
+++ b/pkgs/by-name/po/poedit/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "poedit";
-  version = "3.9";
+  version = "3.9.1";
 
   src = fetchFromGitHub {
     owner = "vslavik";
     repo = "poedit";
     rev = "v${finalAttrs.version}-oss";
-    hash = "sha256-N/o57n624b+StXrT6jBxEFSGElcHdV6wrf/Y2JbA55k=";
+    hash = "sha256-WLXIPvAMJd8zkx1r4XMzjl+NZDpB6WHVSksx6oz1AiA=";
   };
 
   nativeBuildInputs = [
