From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubeb: 0-unstable-2026-07-25 -> 0-unstable-2026-08-19
Date: Fri, 21 Aug 2026 03:35:47 +0000
Message-ID: <554911.patch.2202c14e9b32@nixpkgs.nixlore.dev>
In-Reply-To: <554911@nixpkgs.nixlore.dev>
References: <554911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554911/commits/2202c14e9b329d8dd2bbe580a43cca71a0ea492d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubeb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cubeb/package.nix b/pkgs/by-name/cu/cubeb/package.nix
index af120f03171e..3a4fece7fb76 100644
--- a/pkgs/by-name/cu/cubeb/package.nix
+++ b/pkgs/by-name/cu/cubeb/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cubeb";
-  version = "0-unstable-2026-07-25";
+  version = "0-unstable-2026-08-19";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "cubeb";
-    rev = "ef47ae581df7c2f76058d554b3edde17f9ee7cba";
-    hash = "sha256-vGTB0xsIv89ua9tltdjkxLChVvTKra4kxaWCxszG3x0=";
+    rev = "bce39b6bd1ce1c057edb93c65c75ec9cc774343e";
+    hash = "sha256-BeimaoHyi2ot0KtYRYhArBuCtUE4HCTbAXq9+eAEoWU=";
   };
 
   outputs = [
