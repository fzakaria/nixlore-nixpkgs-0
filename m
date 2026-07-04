From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] directx-headers: 1.619.1 -> 1.721.2
Date: Sat, 04 Jul 2026 00:50:32 +0000
Message-ID: <538282.patch.46624f4faab6@nixpkgs.nixlore.dev>
In-Reply-To: <538282@nixpkgs.nixlore.dev>
References: <538282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538282/commits/46624f4faab63a6debe2a8bd74a27309ed1b6501
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/directx-headers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/directx-headers/package.nix b/pkgs/by-name/di/directx-headers/package.nix
index 26483e8a299e..853adda9d1d7 100644
--- a/pkgs/by-name/di/directx-headers/package.nix
+++ b/pkgs/by-name/di/directx-headers/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "directx-headers";
-  version = "1.619.1";
+  version = "1.721.2";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "DirectX-Headers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-j/oPD44hjk8yH2EUX3gFpBOKWQvoRqBiO9ZH0z/lj/8=";
+    hash = "sha256-mZAyjOEeKzikc1HXbkalqJnHAD8/L6PQJDjJzUzAKXA=";
   };
 
   nativeBuildInputs = [
