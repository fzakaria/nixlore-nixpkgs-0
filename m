From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gimpPlugins.lightning: add version
Date: Wed, 17 Sep 2025 15:17:31 +0000
Message-ID: <443772.patch.4db32a86dde3@nixpkgs.nixlore.dev>
In-Reply-To: <443772@nixpkgs.nixlore.dev>
References: <443772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443772/commits/4db32a86dde3dcdda04b6732abb6c1388fce993c
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://github.com/pixlsus/registry.gimp.org_static/blob/ffcde7400f402728373ff6579947c6ffe87d1a5e/README
---
 pkgs/applications/graphics/gimp/plugins/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 37f886e25e6d..9a09dfcc0053 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -369,7 +369,8 @@ lib.makeScope pkgs.newScope (
     # =============== simple script files ====================
 
     lightning = scriptDerivation {
-      name = "Lightning";
+      pname = "Lightning";
+      version = "0-unstable-2017-08-25";
       src = fetchurl {
         url = "https://github.com/pixlsus/registry.gimp.org_static/raw/master/registry.gimp.org/files/Lightning.scm";
         sha256 = "c14a8f4f709695ede3f77348728a25b3f3ded420da60f3f8de3944b7eae98a49";
