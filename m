From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add insipx
Date: Fri, 14 Nov 2025 00:26:04 +0000
Message-ID: <461408.patch.8ae262c0d5da@nixpkgs.nixlore.dev>
In-Reply-To: <461408@nixpkgs.nixlore.dev>
References: <461408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461408/commits/8ae262c0d5da55ea13383310482e867f118abab8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 382c96146adda6e7388a735d02f0109916e560da)
---
 maintainers/maintainer-list.nix                 | 7 +++++++
 pkgs/build-support/wasm-bindgen-cli/default.nix | 5 ++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1215ed444089..c23bc34dc791 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10686,6 +10686,13 @@
     githubId = 54999;
     name = "Ariel Nunez";
   };
+  insipx = {
+    email = "github@andrewplaza.dev";
+    github = "insipx";
+    githubId = 6452260;
+    name = "Andrew Plaza";
+    keys = [ { fingerprint = "843D 72A9 EB79 A869 2C58  5B3A E773 8A7A 0F5C DB89"; } ];
+  };
   interdependence = {
     email = "git@williamvandervalk.com";
     github = "interdependence";
diff --git a/pkgs/build-support/wasm-bindgen-cli/default.nix b/pkgs/build-support/wasm-bindgen-cli/default.nix
index 112e999323ed..feb51f88313c 100644
--- a/pkgs/build-support/wasm-bindgen-cli/default.nix
+++ b/pkgs/build-support/wasm-bindgen-cli/default.nix
@@ -44,7 +44,10 @@ rustPlatform.buildRustPackage {
       mit
     ];
     description = "Facilitating high-level interactions between wasm modules and JavaScript";
-    maintainers = with lib.maintainers; [ rizary ];
+    maintainers = with lib.maintainers; [
+      rizary
+      insipx
+    ];
     mainProgram = "wasm-bindgen";
   };
 }
