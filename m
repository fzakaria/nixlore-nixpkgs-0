From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arping: 2.26 -> 2.27
Date: Sun, 28 Dec 2025 00:39:38 +0000
Message-ID: <474682.patch.1a02f2354b78@nixpkgs.nixlore.dev>
In-Reply-To: <474682@nixpkgs.nixlore.dev>
References: <474682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474682/commits/1a02f2354b78496210498d858e48f9f7d35405fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arping/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arping/package.nix b/pkgs/by-name/ar/arping/package.nix
index 5acbd4d47f0d..05110fcc3942 100644
--- a/pkgs/by-name/ar/arping/package.nix
+++ b/pkgs/by-name/ar/arping/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "arping";
-  version = "2.26";
+  version = "2.27";
 
   src = fetchFromGitHub {
     owner = "ThomasHabets";
     repo = "arping";
     rev = "arping-${version}";
-    hash = "sha256-uZsUo12ez6sz95fmOg5cmVBJNRH3eEhio8V2efQ29BU=";
+    hash = "sha256-GfIH38LWSayaFXIxi3M3QDkkoYzJoAHMK+hvQgXL1iQ=";
   };
 
   nativeBuildInputs = [
