From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vassal: 3.7.29 -> 3.8.0
Date: Sun, 25 Oct 2026 20:05:20 +0000
Message-ID: <578963.patch.a6bba969561d@nixpkgs.nixlore.dev>
In-Reply-To: <578963@nixpkgs.nixlore.dev>
References: <578963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578963/commits/a6bba969561df6789948642b4a1ab2810a2bbc14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vassal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vassal/package.nix b/pkgs/by-name/va/vassal/package.nix
index f5a6cd5fc0ec..2081142d21f6 100644
--- a/pkgs/by-name/va/vassal/package.nix
+++ b/pkgs/by-name/va/vassal/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "VASSAL";
-  version = "3.7.29";
+  version = "3.8.0";
 
   src = fetchzip {
     url = "https://github.com/vassalengine/vassal/releases/download/${version}/${pname}-${version}-linux.tar.bz2";
-    sha256 = "sha256-czHBCNnm2o4PjZJKU4tht45x/10QhPadBH9Inoh2M9M=";
+    sha256 = "sha256-ahzy5T/jyYRYk8InUrjOT+6pGGpOvxEpHSzsB4xt/LA=";
   };
 
   buildInputs = [
