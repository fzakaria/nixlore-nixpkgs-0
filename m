From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmind: 26.01.03145 -> 26.05.01106
Date: Tue, 19 May 2026 21:48:50 +0000
Message-ID: <522079.patch.7bff64876aa5@nixpkgs.nixlore.dev>
In-Reply-To: <522079@nixpkgs.nixlore.dev>
References: <522079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522079/commits/7bff64876aa5ca87b139633f6b4587f73c84442e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmind/package.nix b/pkgs/by-name/xm/xmind/package.nix
index cfa43153261a..c18c9bf0b28e 100644
--- a/pkgs/by-name/xm/xmind/package.nix
+++ b/pkgs/by-name/xm/xmind/package.nix
@@ -32,11 +32,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmind";
-  version = "26.01.03145-202510170359";
+  version = "26.05.01106-202608091931";
 
   src = fetchurl {
     url = "https://dl3.xmind.app/Xmind-for-Linux-amd64bit-${finalAttrs.version}.deb";
-    hash = "sha256-h7qxDf219+t8oAk8IABs7MyasNd3K/PAM6a79kyaLdw=";
+    hash = "sha256-AXjDS/izF4sUn9nrIoQrzPuvHiRsb8T5EQOSQIHz8kA=";
   };
 
   nativeBuildInputs = [
