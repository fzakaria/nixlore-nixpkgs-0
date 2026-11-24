From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komga: 1.30.1 -> 1.30.2
Date: Tue, 24 Nov 2026 11:05:33 +0000
Message-ID: <592519.patch.2c2ef23bf263@nixpkgs.nixlore.dev>
In-Reply-To: <592519@nixpkgs.nixlore.dev>
References: <592519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592519/commits/2c2ef23bf26346ad6c1879d0f2d37297a67dc3b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/komga/package.nix b/pkgs/by-name/ko/komga/package.nix
index 4d8fa8680117..8dad227764eb 100644
--- a/pkgs/by-name/ko/komga/package.nix
+++ b/pkgs/by-name/ko/komga/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "komga";
-  version = "1.30.1";
+  version = "1.30.2";
 
   src = fetchurl {
     url = "https://github.com/gotson/${pname}/releases/download/${version}/${pname}-${version}.jar";
-    sha256 = "sha256-pEO8gGgAzL7MqE+kM7yDByMPyYWYQiX+AKhVAwd+1tk=";
+    sha256 = "sha256-pXNkaLCEfrMZv4Yodg94U87LjlLdI+I4Vfq+vz4EpDs=";
   };
 
   nativeBuildInputs = [
