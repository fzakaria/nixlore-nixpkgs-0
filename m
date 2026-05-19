From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libexttextcat: 3.4.6 -> 3.4.8
Date: Tue, 19 May 2026 22:25:57 +0000
Message-ID: <522089.patch.3a6603b494f8@nixpkgs.nixlore.dev>
In-Reply-To: <522089@nixpkgs.nixlore.dev>
References: <522089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522089/commits/3a6603b494f87264aeb606a922103885abdf7b31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libexttextcat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libexttextcat/package.nix b/pkgs/by-name/li/libexttextcat/package.nix
index 5531b129e56c..887d1b29f9b9 100644
--- a/pkgs/by-name/li/libexttextcat/package.nix
+++ b/pkgs/by-name/li/libexttextcat/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libexttextcat";
-  version = "3.4.6";
+  version = "3.4.8";
 
   src = fetchurl {
     url = "https://dev-www.libreoffice.org/src/libexttextcat/libexttextcat-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-bXfqziDp6hBsEzDiaO3nDJpKiXRN3CVxVoJ1TsozaN8=";
+    sha256 = "sha256-k+uJ/U/I9WWAY1ThAOd4s6yaJOX8BMJOaoP7HptsnVk=";
   };
 
   meta = {
