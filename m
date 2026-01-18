From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metee: 6.1.0 -> 6.2.1
Date: Sun, 18 Jan 2026 02:10:34 +0000
Message-ID: <481200.patch.a6c391660f56@nixpkgs.nixlore.dev>
In-Reply-To: <481200@nixpkgs.nixlore.dev>
References: <481200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481200/commits/a6c391660f56f142d4d11518e8f7367d8bffd9c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metee/package.nix b/pkgs/by-name/me/metee/package.nix
index 4f4b38bd71f8..042761a11381 100644
--- a/pkgs/by-name/me/metee/package.nix
+++ b/pkgs/by-name/me/metee/package.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "metee";
-  version = "6.1.0";
+  version = "6.2.1";
   src = fetchFromGitHub {
     owner = "intel";
     repo = "metee";
     tag = finalAttrs.version;
-    hash = "sha256-ybTi4pFZAkoO6FAyUOLK+ZbTQb7uwu/sqhYxo06SE9A=";
+    hash = "sha256-TMHc/0N1DUx+aKOCrfBRoQgKj968FIq+FcusyLG0oPI=";
   };
 
   nativeBuildInputs = [ cmake ];
