From: "billy4479" <giachi.ellero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qimgv: enable blur support
Date: Thu, 19 Feb 2026 11:23:01 +0000
Message-ID: <492063.patch.802a48584dd1@nixpkgs.nixlore.dev>
In-Reply-To: <492063@nixpkgs.nixlore.dev>
References: <492063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492063/commits/802a48584dd111b3c85a3398f25e1e50e4912c01
X-GitHub-Login: billy4479
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qimgv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qi/qimgv/package.nix b/pkgs/by-name/qi/qimgv/package.nix
index 94c0430be120..c4caf2161b4a 100644
--- a/pkgs/by-name/qi/qimgv/package.nix
+++ b/pkgs/by-name/qi/qimgv/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation {
   cmakeFlags = [
     "-DVIDEO_SUPPORT=ON"
     "-DUSE_QT5=OFF"
+    "-DKDE_SUPPORT=ON"
   ];
 
   buildInputs = [
@@ -41,6 +42,7 @@ stdenv.mkDerivation {
     kdePackages.qtsvg
     kdePackages.qttools
     kdePackages.kimageformats
+    kdePackages.kwindowsystem
   ];
 
   postPatch = ''
