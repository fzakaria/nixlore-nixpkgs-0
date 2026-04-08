From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-yubikey: 0.5.0-unstable-2024-11-02 -> 0.5.1
Date: Wed, 08 Apr 2026 17:34:02 +0000
Message-ID: <508013.patch.5cb7193be356@nixpkgs.nixlore.dev>
In-Reply-To: <508013@nixpkgs.nixlore.dev>
References: <508013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508013/commits/5cb7193be3562f74b8d3036e2d453f9b102691e4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/str4d/age-plugin-yubikey/releases/tag/v0.5.1
---
 pkgs/by-name/ag/age-plugin-yubikey/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-yubikey/package.nix b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
index 597c2bdfd7af..543bdd51910d 100644
--- a/pkgs/by-name/ag/age-plugin-yubikey/package.nix
+++ b/pkgs/by-name/ag/age-plugin-yubikey/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "age-plugin-yubikey";
-  version = "0.5.0-unstable-2024-11-02";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "str4d";
     repo = "age-plugin-yubikey";
-    rev = "36290c74ebd2723832aae684d43b927c9104f744";
-    hash = "sha256-vfemYGQnn3IzG7Y6iVKHZlYN+55/+A+N/GMG3TLs1h0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RmRc71BhDv1zAyuQ85sK/EXH+Wz6dAA5LqLtgmVWQ4c=";
   };
 
-  cargoHash = "sha256-CVbRKKX2A0MrHgjkjKAXhX80db1fimFlNxusvseUnxQ=";
+  cargoHash = "sha256-7NAQyDelk8m1bTNi6ZrkL1S2h+/OjXQODkjbHfykF4Y=";
 
   nativeBuildInputs = [
     pkg-config
