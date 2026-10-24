From: "paige" <paigely@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impactor: 2.7.1 -> 2.7.2
Date: Sat, 24 Oct 2026 19:31:57 +0000
Message-ID: <578458.patch.659aec09ff8a@nixpkgs.nixlore.dev>
In-Reply-To: <578458@nixpkgs.nixlore.dev>
References: <578458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578458/commits/659aec09ff8a46946997915eb169078bc35c70fc
X-GitHub-Login: ssalggnikool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/impactor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
index 211beb32f291..d46c4a38cf1f 100644
--- a/pkgs/by-name/im/impactor/package.nix
+++ b/pkgs/by-name/im/impactor/package.nix
@@ -18,7 +18,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "impactor";
-  version = "2.7.1";
+  version = "2.7.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -27,10 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "claration";
     repo = "Impactor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GMMtzbnFue+Qk5wvoJWL6xu4vTG06uuARli7Y2ua1Ms=";
+    hash = "sha256-v6j0nC4PSoRhAc6kszD3dZX9cb2FfP2AX181FoNmGyE=";
   };
 
-  cargoHash = "sha256-sQbpob8ZXDJMSEI+/6juAj1Uhey7CGAP3Fb8EJr/VU8=";
+  cargoHash = "sha256-QKvimqfNK9M2FV5ddVhjow0go/NxrQRuHpDYt7UG5zI=";
   doCheck = true;
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
