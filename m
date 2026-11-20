From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] committed: 1.1.11 -> 1.1.12
Date: Fri, 20 Nov 2026 08:56:46 +0000
Message-ID: <590771.patch.28bd4df91ba0@nixpkgs.nixlore.dev>
In-Reply-To: <590771@nixpkgs.nixlore.dev>
References: <590771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590771/commits/28bd4df91ba06ac5606b210adccbdc3b004a1acd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/committed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index 18375d8b5304..63b641a2221d 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -9,7 +9,7 @@
   pkg-config,
 }:
 let
-  version = "1.1.11";
+  version = "1.1.12";
 in
 rustPlatform.buildRustPackage {
   pname = "committed";
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage {
     owner = "crate-ci";
     repo = "committed";
     tag = "v${version}";
-    hash = "sha256-6uWiZRvR7QszZQbGwo+fPbKtr+wsIHVl6iomODz2cu0=";
+    hash = "sha256-giIBcqS5n2SKs8Pc9GInzZakq4uMTrR9nNussDLuPqE=";
   };
 
-  cargoHash = "sha256-qV5WaszJ/VeC6XkgBim3IRmDCU7ieAIGl7Vr5t1F8Ow=";
+  cargoHash = "sha256-YQh8MacpfMCNV4ipwTV/eJ4pn9+TMvc3eZrPFoD+66s=";
 
   nativeBuildInputs = [ pkg-config ];
 
