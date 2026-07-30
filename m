From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbluray: 1.4.1 -> 1.5.0
Date: Thu, 30 Jul 2026 00:28:27 +0000
Message-ID: <547257.patch.36dfc6bf914f@nixpkgs.nixlore.dev>
In-Reply-To: <547257@nixpkgs.nixlore.dev>
References: <547257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547257/commits/36dfc6bf914f15001b50df643f58f0f1319a90ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbluray/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index f32dc6936dea..b0eadb42f235 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -36,11 +36,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "libbluray";
-  version = "1.4.1";
+  version = "1.5.0";
 
   src = fetchurl {
     url = "https://get.videolan.org/libbluray/${version}/libbluray-${version}.tar.xz";
-    hash = "sha256-drXcQAl/KNyk67AJyY7VEyGyknRT91zHLPdKzQm59Ek=";
+    hash = "sha256-9nZAjpGl0yGr+LjU39rjYgXCl9q1xUw+xRljkCX0dKI=";
   };
 
   postPatch =
