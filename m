From: "Tomasz Fiszer" <tfiszer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adguardhome: 0.107.79 -> 0.107.80
Date: Sun, 08 Nov 2026 21:15:27 +0000
Message-ID: <585116.patch.67cc3371aec5@nixpkgs.nixlore.dev>
In-Reply-To: <585116@nixpkgs.nixlore.dev>
References: <585116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585116/commits/67cc3371aec5af4bb1d41465dff0a27700a251a1
X-GitHub-Login: dr3adl0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adguardhome/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
index 855fcdfae95c..387f3f5e55e8 100644
--- a/pkgs/by-name/ad/adguardhome/package.nix
+++ b/pkgs/by-name/ad/adguardhome/package.nix
@@ -9,15 +9,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "adguardhome";
-  version = "0.107.79";
+  version = "0.107.80";
   src = fetchFromGitHub {
     owner = "AdguardTeam";
     repo = "AdGuardHome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2naPxr+ejMKjUz4SWP45XJ6sRd+Ju09+3kjufhRY1Xw=";
+    hash = "sha256-B+Li3aeijXFcc+AAXkafinldEluHu1oeUdk919eGkxQ=";
   };
 
-  vendorHash = "sha256-I0Zqo3s6s8UJ3IJJng32/27WUo/6zPy+jxj98Vh/ja8=";
+  vendorHash = "sha256-xQUbRYS1z9WI8x0Uw/QNrITw8Itof6KxRdtnC0DJVkg=";
 
   dashboard = buildNpmPackage {
     inherit (finalAttrs) src version;
