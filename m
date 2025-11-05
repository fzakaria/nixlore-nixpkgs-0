From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flat-remix-icon-theme: 20240201 -> 20250709
Date: Wed, 05 Nov 2025 01:13:12 +0000
Message-ID: <458674.patch.d4c985524fe3@nixpkgs.nixlore.dev>
In-Reply-To: <458674@nixpkgs.nixlore.dev>
References: <458674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458674/commits/d4c985524fe3c2ac9a64ebf997d7ac601a53c3c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flat-remix-icon-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flat-remix-icon-theme/package.nix b/pkgs/by-name/fl/flat-remix-icon-theme/package.nix
index 18f55e5cbda9..6f558a0b8ab6 100644
--- a/pkgs/by-name/fl/flat-remix-icon-theme/package.nix
+++ b/pkgs/by-name/fl/flat-remix-icon-theme/package.nix
@@ -11,13 +11,13 @@
 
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
