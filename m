From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnss_nis: 3.2 -> 3.4
Date: Wed, 27 Aug 2025 14:44:54 +0000
Message-ID: <437540.patch.7709e56ffbb1@nixpkgs.nixlore.dev>
In-Reply-To: <437540@nixpkgs.nixlore.dev>
References: <437540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437540/commits/7709e56ffbb1d96b0e7ee71cc8d1abe02d547280
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnss_nis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnss_nis/package.nix b/pkgs/by-name/li/libnss_nis/package.nix
index 7ac586d41aec..8bf05cdabad0 100644
--- a/pkgs/by-name/li/libnss_nis/package.nix
+++ b/pkgs/by-name/li/libnss_nis/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libnss_nis";
-  version = "3.2";
+  version = "3.4";
 
   nativeBuildInputs = [
     autoreconfHook
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     owner = "thkukuk";
     repo = "libnss_nis";
     rev = "v${version}";
-    hash = "sha256-dt5wL+v98Heg6395BOwNssXLXmoOKFnRXGqlOknYYPs=";
+    hash = "sha256-FWAyf4soSUpNrYzSefNWthEMfQEopfYX9pMDf1rNK6c=";
   };
 
   outputs = [ "out" ];
