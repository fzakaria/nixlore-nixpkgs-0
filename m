From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdivsufsort: fix build with recent cmake
Date: Tue, 07 Oct 2025 09:17:16 +0000
Message-ID: <449427.patch.f7f81c00785c@nixpkgs.nixlore.dev>
In-Reply-To: <449427@nixpkgs.nixlore.dev>
References: <449427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449427/commits/f7f81c00785c7a2ab543199d56a1f4f57219791b
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/li/libdivsufsort/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libdivsufsort/package.nix b/pkgs/by-name/li/libdivsufsort/package.nix
index 9a229a015875..05f3f629fa8d 100644
--- a/pkgs/by-name/li/libdivsufsort/package.nix
+++ b/pkgs/by-name/li/libdivsufsort/package.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DBUILD_DIVSUFSORT64=YES"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
   ];
 
   nativeBuildInputs = [ cmake ];
