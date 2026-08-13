From: "Dennis Stengele" <dennis@stengele.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glabels-qt: Add qrencode as nativeBuildInput to enable QR code generation
Date: Thu, 13 Aug 2026 18:28:58 +0000
Message-ID: <552372.patch.39c2f2a8e301@nixpkgs.nixlore.dev>
In-Reply-To: <552372@nixpkgs.nixlore.dev>
References: <552372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552372/commits/39c2f2a8e301fcde370015cbc70b4353c8a22a23
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glabels-qt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
index da8c47a5c03c..fdb3f51a8148 100644
--- a/pkgs/by-name/gl/glabels-qt/package.nix
+++ b/pkgs/by-name/gl/glabels-qt/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   qt6,
+  qrencode,
 }:
 
 stdenv.mkDerivation {
@@ -21,6 +22,7 @@ stdenv.mkDerivation {
     cmake
     qt6.wrapQtAppsHook
     qt6.qttools
+    qrencode
   ];
 
   meta = {
