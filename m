From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komga: 1.30.2 -> 1.30.3
Date: Tue, 08 Dec 2026 09:51:33 +0000
Message-ID: <599149.patch.64f4504e8043@nixpkgs.nixlore.dev>
In-Reply-To: <599149@nixpkgs.nixlore.dev>
References: <599149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599149/commits/64f4504e8043d7fb200e59f8a204d69227467754
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/komga/package.nix b/pkgs/by-name/ko/komga/package.nix
index 8dad227764eb..633bf080f956 100644
--- a/pkgs/by-name/ko/komga/package.nix
+++ b/pkgs/by-name/ko/komga/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "komga";
-  version = "1.30.2";
+  version = "1.30.3";
 
   src = fetchurl {
     url = "https://github.com/gotson/${pname}/releases/download/${version}/${pname}-${version}.jar";
-    sha256 = "sha256-pXNkaLCEfrMZv4Yodg94U87LjlLdI+I4Vfq+vz4EpDs=";
+    sha256 = "sha256-0kvZfvOPo84S0a+sMhQzpJbEYrziiWTzM0bfNmtXjGk=";
   };
 
   nativeBuildInputs = [
