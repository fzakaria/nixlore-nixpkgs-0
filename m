From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mosquitto: 2.1.2 -> 2.1.4
Date: Wed, 18 Nov 2026 01:39:13 +0000
Message-ID: <589719.patch.9305491faed5@nixpkgs.nixlore.dev>
In-Reply-To: <589719@nixpkgs.nixlore.dev>
References: <589719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589719/commits/9305491faed50e77a8063b38d9ddcc4f61ef1f1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mosquitto/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mosquitto/package.nix b/pkgs/by-name/mo/mosquitto/package.nix
index 7a570c24fba0..f2d1b16612f3 100644
--- a/pkgs/by-name/mo/mosquitto/package.nix
+++ b/pkgs/by-name/mo/mosquitto/package.nix
@@ -34,7 +34,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mosquitto";
-  version = "2.1.2";
+  version = "2.1.4";
   # Tests disabled: upstream test suite requires additional Python deps,
   # uses chown() to fixed UIDs, and relies on signal handling that breaks
   # in sandboxed builds. Re-enable once upstream tests are sandbox-friendly.
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "eclipse-mosquitto";
     repo = "mosquitto";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Zl55yjuzQY2fyaKs/zLaJ7a3OONKTDQPaT+DpPURdZI=";
+    hash = "sha256-uJF9fBmt13crW1SPuT948xGfSQ+SiN8HKB0rQif4ZUw=";
   };
 
   postPatch = ''
