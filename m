From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrutiny: 0.9.5 -> 0.10.0
Date: Mon, 09 Nov 2026 23:03:08 +0000
Message-ID: <585764.patch.c18b952a655a@nixpkgs.nixlore.dev>
In-Reply-To: <585764@nixpkgs.nixlore.dev>
References: <585764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585764/commits/c18b952a655a1eb6419f85972196a4814a0c2e1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrutiny/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
index 29c247a0c837..8f051e51b1d2 100644
--- a/pkgs/by-name/sc/scrutiny/package.nix
+++ b/pkgs/by-name/sc/scrutiny/package.nix
@@ -14,7 +14,7 @@ let
       pname = "${finalAttrs.pname}-webapp";
       src = "${finalAttrs.src}/webapp/frontend";
 
-      npmDepsHash = "sha256-d8rK99cWgS24/+5Q6PT64LwmTDXRZb4at9rNDNI8vAQ=";
+      npmDepsHash = "sha256-iprdyz9x6Bzn8lymBKBAf3cMe8r5fmW78TNKa488XAg=";
 
       buildPhase = ''
         runHook preBuild
@@ -33,18 +33,18 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "scrutiny";
-  version = "0.9.5";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "AnalogJ";
     repo = "scrutiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WhValn6Wn36aSJq9WTO7lMhLfRos0R0T80364LADQEo=";
+    hash = "sha256-cJpn2FPbv/sEuleU9GUZiYl3mi6r6TuVJb117PJv1lo=";
   };
 
   subPackages = "webapp/backend/cmd/scrutiny";
 
-  vendorHash = "sha256-UdQ9O/l32XgRZNR/vQeBJhhAGQ6vNvle/+DY1fi6XaY=";
+  vendorHash = "sha256-d9DHXbvEOpg7Igae25v88DNXOrEI7dRVl+I84R7eve4=";
 
   env.CGO_ENABLED = 0;
 
