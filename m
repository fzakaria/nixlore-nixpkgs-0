From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pods: 3.2.0 -> 3.3.0
Date: Thu, 22 Oct 2026 20:14:36 +0000
Message-ID: <577520.patch.b88421838487@nixpkgs.nixlore.dev>
In-Reply-To: <577520@nixpkgs.nixlore.dev>
References: <577520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577520/commits/b8842183848767cc96fa9739c8e649a06b862990
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pods/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pods/package.nix b/pkgs/by-name/po/pods/package.nix
index 8fe86a2d3f16..ff3563d10ff7 100644
--- a/pkgs/by-name/po/pods/package.nix
+++ b/pkgs/by-name/po/pods/package.nix
@@ -23,18 +23,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pods";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "marhkb";
     repo = "pods";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9uZMERhCh3OFdJ7XnVDRm0ponRuSIIj/7lq3vVopv0s=";
+    hash = "sha256-Euo3cbZYGdhvbYUG5ow9ajGv5ylqRG03/TdVc0VV4gg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Qje5GJG6LnFQAPIZkxo7xinU1AlFUXHMK/yBLO7+mPw=";
+    hash = "sha256-ejk++8riGsr1exL7jrdOo3g3EPidG0hrz8zoy0tIT8Q=";
   };
 
   nativeBuildInputs = [
