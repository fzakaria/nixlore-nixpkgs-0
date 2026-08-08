From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flat-remix-icon-theme: 20240201 -> 20250709
Date: Sat, 08 Aug 2026 03:01:27 +0000
Message-ID: <550375.patch.1923cdbf892f@nixpkgs.nixlore.dev>
In-Reply-To: <550375@nixpkgs.nixlore.dev>
References: <550375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550375/commits/1923cdbf892f90cadcc76db4b4338b39d053c541
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flat-remix-icon-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flat-remix-icon-theme/package.nix b/pkgs/by-name/fl/flat-remix-icon-theme/package.nix
index cbfccd16b3f2..7c3ed8224e0c 100644
--- a/pkgs/by-name/fl/flat-remix-icon-theme/package.nix
+++ b/pkgs/by-name/fl/flat-remix-icon-theme/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "flat-remix-icon-theme";
-  version = "20240201";
+  version = "20250709";
 
   src = fetchFromGitHub {
     owner = "daniruiz";
     repo = "flat-remix";
     tag = finalAttrs.version;
-    hash = "sha256-3TkBRgoT2AW0Sb0CrXdxh53/jYARAMFC/TIj/r/zruo=";
+    hash = "sha256-hV+WIDay9hqgazMNcyh4+ZRqXkKKAwXTAD5ySAXud2Y=";
   };
 
   nativeBuildInputs = [
