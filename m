From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-fido2prf: 0.3.0 -> 0.3.1
Date: Fri, 28 Aug 2026 15:23:24 +0000
Message-ID: <557437.patch.2778556b64f9@nixpkgs.nixlore.dev>
In-Reply-To: <557437@nixpkgs.nixlore.dev>
References: <557437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557437/commits/2778556b64f9dcdfc6bab4c1106d4fdc0701df2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-fido2prf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-fido2prf/package.nix b/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
index 0665af9265d1..d2c9428f6b81 100644
--- a/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
+++ b/pkgs/by-name/ag/age-plugin-fido2prf/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "age-plugin-fido2prf";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "typage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JGEn1xIzfLyoCWd/aRRG08Z/OoviEyZF+tGEfcj9DXw=";
+    hash = "sha256-vwE4u7xMHe0pGY/18ZbIAnoMyFyWlIbVbpQH4ZIbgZ8=";
   };
 
   srcRoot = "${finalAttrs.src}/fido2prf/cmd/age-plugin-fido2prf";
