From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] QuadProgpp: unstable-2023-01-20 -> 1.2.2-unstable-2025-12-03
Date: Tue, 20 Jan 2026 21:41:17 +0000
Message-ID: <482083.patch.ed75d2f185a2@nixpkgs.nixlore.dev>
In-Reply-To: <482083@nixpkgs.nixlore.dev>
References: <482083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482083/commits/ed75d2f185a2b28a9dd3b6f868751583f475ead1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/QuadProgpp/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/qu/QuadProgpp/package.nix b/pkgs/by-name/qu/QuadProgpp/package.nix
index 3ec83d2b3765..50861e076df6 100644
--- a/pkgs/by-name/qu/QuadProgpp/package.nix
+++ b/pkgs/by-name/qu/QuadProgpp/package.nix
@@ -7,26 +7,19 @@
 
 stdenv.mkDerivation {
   pname = "quadprogpp";
-  version = "unstable-2023-01-20";
+  version = "1.2.2-unstable-2025-12-03";
 
   src = fetchFromGitHub {
     owner = "liuq";
     repo = "QuadProgpp";
-    rev = "4c51d91deb5af251957edf9454bfb74279a4544e";
-    hash = "sha256-uozwuTAOPsRwYM9KyG3V0hwcmaPpfZPID9Wdd4olsvY=";
+    rev = "0c25447365c980876fdc395f55d60300a5e5793c";
+    hash = "sha256-yXKctOTBbUNiSM2j7hKfSvd1i7FH7kcgP990DXVkrRY=";
   };
 
   nativeBuildInputs = [
     cmake
   ];
 
-  postPatch = ''
-    # Inline https://github.com/liuq/QuadProgpp/pull/32
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'cmake_minimum_required(VERSION 3.0)' \
-      'cmake_minimum_required(VERSION 3.10)'
-  '';
-
   meta = {
     description = "C++ library for Quadratic Programming";
     longDescription = ''
