From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonup-rs: 0.15.1 -> 0.16.0
Date: Thu, 19 Nov 2026 13:50:43 +0000
Message-ID: <590471.patch.41f11ac485c4@nixpkgs.nixlore.dev>
In-Reply-To: <590471@nixpkgs.nixlore.dev>
References: <590471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590471/commits/41f11ac485c4ecef6224d5265b6c27df461d4a91
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pr/protonup-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
index be59d79fb130..af85223a97bc 100644
--- a/pkgs/by-name/pr/protonup-rs/package.nix
+++ b/pkgs/by-name/pr/protonup-rs/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "protonup-rs";
-  version = "0.15.1";
+  version = "0.16.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "auyer";
     repo = "protonup-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b4ZYHoJoGayt2jTFMBaLP8UrVqKQDNXzM9/kLbkSgaA=";
+    hash = "sha256-FqquDQjjff4cETJPEX4Io0KBk7eTbx0uJ1An+sRWmLk=";
   };
 
-  cargoHash = "sha256-j4eWSQUIsH4E45NgMLIWA+IpyBLh3IJwLoXIr8wSEaY=";
+  cargoHash = "sha256-yF9/1Qk1iLVJ0/giecDW4J+0Sa8Vnz7xq/69uIKyLyg=";
 
   nativeBuildInputs = [ pkg-config ];
 
