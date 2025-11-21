From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metee: 6.0.2 -> 6.1.0
Date: Fri, 21 Nov 2025 15:05:26 +0000
Message-ID: <463778.patch.f73ed4daf687@nixpkgs.nixlore.dev>
In-Reply-To: <463778@nixpkgs.nixlore.dev>
References: <463778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463778/commits/f73ed4daf687a7968dbdd3e3f13f783b023d0f32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metee/package.nix b/pkgs/by-name/me/metee/package.nix
index 144ee6ba2f61..4f4b38bd71f8 100644
--- a/pkgs/by-name/me/metee/package.nix
+++ b/pkgs/by-name/me/metee/package.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "metee";
-  version = "6.0.2";
+  version = "6.1.0";
   src = fetchFromGitHub {
     owner = "intel";
     repo = "metee";
     tag = finalAttrs.version;
-    hash = "sha256-eQpw0VdO+JGtgW4FGduoxY0Gji4hFPSONcEzDRcgWGU=";
+    hash = "sha256-ybTi4pFZAkoO6FAyUOLK+ZbTQb7uwu/sqhYxo06SE9A=";
   };
 
   nativeBuildInputs = [ cmake ];
