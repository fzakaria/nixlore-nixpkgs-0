From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] committed: 1.1.10 -> 1.1.11
Date: Tue, 03 Mar 2026 04:39:25 +0000
Message-ID: <496087.patch.bbc298c6ec1d@nixpkgs.nixlore.dev>
In-Reply-To: <496087@nixpkgs.nixlore.dev>
References: <496087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496087/commits/bbc298c6ec1dcd31dda4f46ba54a993bb699c1aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/committed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index ff51e1fc7507..2480611315fc 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -7,7 +7,7 @@
   git,
 }:
 let
-  version = "1.1.10";
+  version = "1.1.11";
 in
 rustPlatform.buildRustPackage {
   pname = "committed";
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage {
     owner = "crate-ci";
     repo = "committed";
     tag = "v${version}";
-    hash = "sha256-shYfKpQl0hv9m/x9UuWFksdNB6mkeQPFPP16vGxUbVw=";
+    hash = "sha256-6uWiZRvR7QszZQbGwo+fPbKtr+wsIHVl6iomODz2cu0=";
   };
 
-  cargoHash = "sha256-CK/vYcxYXE/hEq1h9mgwrYyeS36hfiYC8WDJN9iNH6s=";
+  cargoHash = "sha256-qV5WaszJ/VeC6XkgBim3IRmDCU7ieAIGl7Vr5t1F8Ow=";
 
   nativeCheckInputs = [
     git
