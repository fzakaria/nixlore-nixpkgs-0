From: =?utf-8?q?C=C3=A9sar_Gonz=C3=A1lez_Gir=C3=B3n?= <ipog71@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: hash error
Date: Wed, 13 May 2026 00:30:20 +0000
Message-ID: <519594.patch.cc55af02287f@nixpkgs.nixlore.dev>
In-Reply-To: <519594@nixpkgs.nixlore.dev>
References: <519594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519594/commits/cc55af02287feea2bb48e795f2fbb4ce7444f270
X-GitHub-Login: Gambled23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
index 6b089dcdad8e..c6af256397ba 100644
--- a/pkgs/by-name/al/altus/package.nix
+++ b/pkgs/by-name/al/altus/package.nix
@@ -12,7 +12,7 @@ let
   src = fetchurl {
     name = "altus-${version}.AppImage";
     url = "https://github.com/amanharwara/altus/releases/download/${version}/Altus-${version}.AppImage";
-    hash = "sha256-1cdjhrpzsl5m6h2f15bl0vaczw9ynd91p95vjydk4k5wcf2l03ac";
+    hash = "sha256-TA1AhWO8TDKbl7ukG1KzPvHP1AZ0leAENLVQ/W+GsrE=";
   };
 
   appimageContents = appimageTools.extractType2 {
