From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-readme: 3.4.1 -> 3.4.2
Date: Wed, 02 Dec 2026 07:55:35 +0000
Message-ID: <596469.patch.9b92314f79e5@nixpkgs.nixlore.dev>
In-Reply-To: <596469@nixpkgs.nixlore.dev>
References: <596469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596469/commits/9b92314f79e5edb7eb3f5b04c77b89f6529fe185
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-readme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-readme/package.nix b/pkgs/by-name/ca/cargo-readme/package.nix
index b732831daa30..93520c57be74 100644
--- a/pkgs/by-name/ca/cargo-readme/package.nix
+++ b/pkgs/by-name/ca/cargo-readme/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-readme";
-  version = "3.4.1";
+  version = "3.4.2";
 
   src = fetchFromGitHub {
     owner = "webern";
     repo = "cargo-readme";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-9Tkw/mgHsTsPgJs/C2gBkBSPGfcfZe+P0KkUp89WZ3c=";
+    sha256 = "sha256-7VZtgTVm/u3M92GmS9L8U7E/zBFriYgC+Tra9uDgvOg=";
   };
 
-  cargoHash = "sha256-1mCTK4NA2LVKbCgBsF+wvJoXjw6TOMagamNDkFkOzQA=";
+  cargoHash = "sha256-FUIeVvGfzvaqu3LAzAatmXvcC2HTBX8YpUG5Yc/l244=";
 
   # disable doc tests
   cargoTestFlags = [
