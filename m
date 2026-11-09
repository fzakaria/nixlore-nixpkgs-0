From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck: 1.69.0 -> 1.70.0
Date: Mon, 09 Nov 2026 14:11:20 +0000
Message-ID: <585488.patch.f47278d3506d@nixpkgs.nixlore.dev>
In-Reply-To: <585488@nixpkgs.nixlore.dev>
References: <585488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585488/commits/f47278d3506d7debafc3b222ac55f56907740b8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
index 49323d16586a..126f9c8d2826 100644
--- a/pkgs/by-name/de/deck/package.nix
+++ b/pkgs/by-name/de/deck/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "deck";
-  version = "1.69.0";
+  version = "1.70.0";
 
   src = fetchFromGitHub {
     owner = "Kong";
     repo = "deck";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RE2hJikv82FAdmiWL1vEZnjotFFc7uyuIBz0bpYil2o=";
+    hash = "sha256-a65sr6UYW3hPHThj/1/xokPN9K02A7N6fUckKTh/h2o=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
   ];
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-iIFP+n5hdsodISbaHDXiQ50imPGb5MH8oo4z0yah1CU=";
+  vendorHash = "sha256-jZdacu1WwLh+hWsysCbwHl8AeHCAxkUvPG1v5KsncNs=";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd deck \
