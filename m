From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mender-artifact: 4.4.1 -> 4.4.2
Date: Mon, 07 Sep 2026 09:54:52 +0000
Message-ID: <560820.patch.ff7099e51b40@nixpkgs.nixlore.dev>
In-Reply-To: <560820@nixpkgs.nixlore.dev>
References: <560820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560820/commits/ff7099e51b40ab79eb234b2209c0a18eb5df7cf7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mender-artifact/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix
index f2bc365dd60e..d62df54ead9d 100644
--- a/pkgs/by-name/me/mender-artifact/package.nix
+++ b/pkgs/by-name/me/mender-artifact/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mender-artifact";
-  version = "4.4.1";
+  version = "4.4.2";
 
   src = fetchFromGitHub {
     owner = "mendersoftware";
     repo = "mender-artifact";
     tag = finalAttrs.version;
-    hash = "sha256-N2Q8jGuwqcawqypUu1ZZOZgbR8fT1PCwErk0CMFcllc=";
+    hash = "sha256-Be84RAoxNAz2W7yGi68mwb11TySKfAQ+wl4K67sHBxI=";
   };
 
   nativeBuildInputs = [
