From: "Rebecca Turner" <rebeccat@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npingler: 0.5.0 -> 0.6.0
Date: Tue, 23 Jun 2026 19:42:45 +0000
Message-ID: <534720.patch.4bae8e009793@nixpkgs.nixlore.dev>
In-Reply-To: <534720@nixpkgs.nixlore.dev>
References: <534720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534720/commits/4bae8e0097930bee26824e86b08cca4833519c16
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/9999years/npingler/releases/tag/v0.6.0

Diff: https://github.com/9999years/npingler/compare/v0.5.0...v0.6.0
---
 pkgs/by-name/np/npingler/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npingler/package.nix b/pkgs/by-name/np/npingler/package.nix
index a50db57437fa..5788fc1ab027 100644
--- a/pkgs/by-name/np/npingler/package.nix
+++ b/pkgs/by-name/np/npingler/package.nix
@@ -14,16 +14,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "npingler";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "9999years";
     repo = "npingler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vEaIhHN0nNmZbl2oUZzV0s9TyZauq0rY3ACJW6sw2xc=";
+    hash = "sha256-C6LJzaT2cfs2EN5Y2TAJv6vujvrNemD5QPyfnISjUvU=";
   };
 
-  cargoHash = "sha256-xwhdlotwr9lyha4nn+meQnHE3/Dge+lT1QPHv+LWiv0=";
+  cargoHash = "sha256-BkS7W9KCxVrOLpAmI7dC6EWhis0rYfuXcoEmhgQ0WlA=";
 
   buildFeatures = [ "clap_mangen" ];
 
