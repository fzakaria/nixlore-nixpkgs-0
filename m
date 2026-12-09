From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libspiro: 20240903 -> 20261208
Date: Wed, 09 Dec 2026 13:18:37 +0000
Message-ID: <599826.patch.d39a068dd1dc@nixpkgs.nixlore.dev>
In-Reply-To: <599826@nixpkgs.nixlore.dev>
References: <599826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599826/commits/d39a068dd1dc930c5707618ad8b352df37f3d409
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspiro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libspiro/package.nix b/pkgs/by-name/li/libspiro/package.nix
index 1d5706ed67c1..6defdf9ec17f 100644
--- a/pkgs/by-name/li/libspiro/package.nix
+++ b/pkgs/by-name/li/libspiro/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libspiro";
-  version = "20240903";
+  version = "20261208";
 
   src = fetchFromGitHub {
     owner = "fontforge";
     repo = "libspiro";
     rev = finalAttrs.version;
-    sha256 = "sha256-psEF1SWkire6ngEUcMU0xnGYaT8ktqDCBlBckToGUMg=";
+    sha256 = "sha256-mIADVGy1abMDseHyWOj+xa+YvTVhzaPBFZTD/xloLME=";
   };
 
   nativeBuildInputs = [
