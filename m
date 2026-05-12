From: "Rajveer Singh" <therajveersingh@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixbox: 0.1.0 -> 0.1.8
Date: Tue, 12 May 2026 10:15:29 +0000
Message-ID: <519327.patch.0938495e36a3@nixpkgs.nixlore.dev>
In-Reply-To: <519327@nixpkgs.nixlore.dev>
References: <519327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519327/commits/0938495e36a3080ed608083ea45a4c3c201e8b85
X-GitHub-Login: SINGH-RAJVEER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixbox/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixbox/package.nix b/pkgs/by-name/ni/nixbox/package.nix
index 44eaef10d84f..b9179e24ed87 100644
--- a/pkgs/by-name/ni/nixbox/package.nix
+++ b/pkgs/by-name/ni/nixbox/package.nix
@@ -1,15 +1,19 @@
-{ lib, rustPlatform, fetchCrate }:
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "nixbox";
-  version = "0.1.0";
+  version = "0.1.8";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-+xOoEV4wUxLmeHZd7W32sVAMu6cCP4/NlSHAURkeCOM=";
+    hash = "sha256-+BYx8GecYy6Kc4zLlqskrF/5ZH/YzIIpTEe7SAhWhqM=";
   };
 
-  cargoHash = "sha256-3YJ56WxmTSNSSe8KhX0SLhMt1MXyDa1XAgUsyHHbLtI=";
+  cargoHash = "sha256-n2+1fXZhOy6CwRKNuEcZiQvS6BE1CKSgITDl/IhyTGc=";
 
   __structuredAttrs = true;
 
