From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdman: 2024.07.05 -> 2026.11.13
Date: Sat, 14 Nov 2026 13:11:04 +0000
Message-ID: <588166.patch.76cbe9e8e02d@nixpkgs.nixlore.dev>
In-Reply-To: <588166@nixpkgs.nixlore.dev>
References: <588166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588166/commits/76cbe9e8e02dfd07b9ed3081c882cdc4cd72e564
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stdman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stdman/package.nix b/pkgs/by-name/st/stdman/package.nix
index 43678c941346..0fed31e5a660 100644
--- a/pkgs/by-name/st/stdman/package.nix
+++ b/pkgs/by-name/st/stdman/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stdman";
-  version = "2024.07.05";
+  version = "2026.11.13";
 
   src = fetchFromGitHub {
     owner = "jeaye";
     repo = "stdman";
     rev = finalAttrs.version;
-    sha256 = "sha256-/yJqKwJHonnBkP6/yQQJT3yPyYO6/nFAf4XFrgl3L0A=";
+    sha256 = "sha256-snogj+hPShT/N/e146lD0iqL2R3I83VoYnoa00M/E4A=";
   };
 
   outputDevdoc = "out";
