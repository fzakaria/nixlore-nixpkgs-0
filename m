From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komga: 1.29.2 -> 1.30.1
Date: Thu, 12 Nov 2026 01:45:18 +0000
Message-ID: <586990.patch.c9b80015643b@nixpkgs.nixlore.dev>
In-Reply-To: <586990@nixpkgs.nixlore.dev>
References: <586990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586990/commits/c9b80015643b4a7d88581490f06c83748320a7b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/komga/package.nix b/pkgs/by-name/ko/komga/package.nix
index 3b178bc4105f..4d8fa8680117 100644
--- a/pkgs/by-name/ko/komga/package.nix
+++ b/pkgs/by-name/ko/komga/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "komga";
-  version = "1.29.2";
+  version = "1.30.1";
 
   src = fetchurl {
     url = "https://github.com/gotson/${pname}/releases/download/${version}/${pname}-${version}.jar";
-    sha256 = "sha256-Qvyqwpy9ABmcXBbxsliCvVp868aV12HwT0Uy0IoiBj8=";
+    sha256 = "sha256-pEO8gGgAzL7MqE+kM7yDByMPyYWYQiX+AKhVAwd+1tk=";
   };
 
   nativeBuildInputs = [
