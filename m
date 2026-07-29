From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dab_lib: fix version, license
Date: Wed, 29 Jul 2026 01:21:33 +0000
Message-ID: <546905.patch.d23e20acb148@nixpkgs.nixlore.dev>
In-Reply-To: <546905@nixpkgs.nixlore.dev>
References: <546905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546905/commits/d23e20acb148dbf3d04fde285b4a3490c7e3bde4
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dab_lib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dab_lib/package.nix b/pkgs/by-name/da/dab_lib/package.nix
index b783bafe7cea..cc3f3c2058f7 100644
--- a/pkgs/by-name/da/dab_lib/package.nix
+++ b/pkgs/by-name/da/dab_lib/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dab_lib";
-  version = "unstable-2023-03-02";
+  version = "0.8-unstable-2023-03-02";
 
   src = fetchFromGitHub {
     owner = "JvanKatwijk";
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "DAB/DAB+ decoding library";
     homepage = "https://github.com/JvanKatwijk/dab-cmdline";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       aciceri
       alexwinter
