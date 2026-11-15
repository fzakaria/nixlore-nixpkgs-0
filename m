From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: 7.27.2 -> 8.2.0
Date: Sun, 15 Nov 2026 23:16:15 +0000
Message-ID: <588792.patch.91d3d4abef9e@nixpkgs.nixlore.dev>
In-Reply-To: <588792@nixpkgs.nixlore.dev>
References: <588792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588792/commits/91d3d4abef9ecca2e354446742a735ed1fa81eca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdrangel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index 975120e18f49..fb545cadc2dc 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -48,13 +48,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdrangel";
-  version = "7.27.2";
+  version = "8.2.0";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hq43N6wK8qhGmVOWaslDcPMCLFznzdgziLZq0Ver/AI=";
+    hash = "sha256-h4gn/uMQcwS1pn7F4o72H6OXGjh2BRu6c0+TM8+YhR8=";
   };
 
   __structuredAttrs = true;
