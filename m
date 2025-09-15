From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add insipx
Date: Mon, 15 Sep 2025 15:12:55 +0000
Message-ID: <443183.patch.382c96146add@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183/commits/382c96146adda6e7388a735d02f0109916e560da
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 7 +++++++
 pkgs/build-support/wasm-bindgen-cli/default.nix | 5 ++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 13942931a005..c2de3fad6416 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11067,6 +11067,13 @@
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
   Intuinewin = {
     email = "antoinelabarussias@gmail.com";
     github = "Intuinewin";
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
