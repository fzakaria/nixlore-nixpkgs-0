From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libexttextcat: 3.4.8 -> 3.4.9
Date: Mon, 09 Nov 2026 03:57:11 +0000
Message-ID: <585255.patch.bd4ed39c7459@nixpkgs.nixlore.dev>
In-Reply-To: <585255@nixpkgs.nixlore.dev>
References: <585255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585255/commits/bd4ed39c7459821430f01d5aa9745966f2be761c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libexttextcat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libexttextcat/package.nix b/pkgs/by-name/li/libexttextcat/package.nix
index 887d1b29f9b9..ffd5dca25b50 100644
--- a/pkgs/by-name/li/libexttextcat/package.nix
+++ b/pkgs/by-name/li/libexttextcat/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libexttextcat";
-  version = "3.4.8";
+  version = "3.4.9";
 
   src = fetchurl {
     url = "https://dev-www.libreoffice.org/src/libexttextcat/libexttextcat-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-k+uJ/U/I9WWAY1ThAOd4s6yaJOX8BMJOaoP7HptsnVk=";
+    sha256 = "sha256-cemjzGxKJw79YddigWZDQeH7BBK1kfGTlRZBOpktHoc=";
   };
 
   meta = {
