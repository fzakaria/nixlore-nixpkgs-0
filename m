From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pspp: 2.1.1 -> 2.1.2
Date: Tue, 22 Sep 2026 12:53:21 +0000
Message-ID: <565835.patch.51b64d414aea@nixpkgs.nixlore.dev>
In-Reply-To: <565835@nixpkgs.nixlore.dev>
References: <565835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565835/commits/51b64d414aea96f7f49ed2f3877d236a6b083211
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pspp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/pspp/package.nix b/pkgs/by-name/ps/pspp/package.nix
index 7585269dc3d5..08a2ddc9fca2 100644
--- a/pkgs/by-name/ps/pspp/package.nix
+++ b/pkgs/by-name/ps/pspp/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pspp";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchurl {
     url = "mirror://gnu/pspp/pspp-${version}.tar.gz";
-    sha256 = "sha256-teVQk3vfpmoebKcpGVJy6OXmaz4EaGstg/suZtTvFMM=";
+    sha256 = "sha256-BC4IJ5Z59KtRfQHQJBFfcZHrTQreIiwMopZgRAbus74=";
   };
 
   nativeBuildInputs = [
