From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cqlsh-rs: 0.5.17 -> 0.5.18
Date: Mon, 02 Nov 2026 17:47:52 +0000
Message-ID: <582329.patch.1b1dadcc5a30@nixpkgs.nixlore.dev>
In-Reply-To: <582329@nixpkgs.nixlore.dev>
References: <582329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582329/commits/1b1dadcc5a302324c3d8b8c426db7ed1442bcf49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cq/cqlsh-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cq/cqlsh-rs/package.nix b/pkgs/by-name/cq/cqlsh-rs/package.nix
index 693478605d9d..51e710e1b853 100644
--- a/pkgs/by-name/cq/cqlsh-rs/package.nix
+++ b/pkgs/by-name/cq/cqlsh-rs/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cqlsh-rs";
-  version = "0.5.17";
+  version = "0.5.18";
 
   src = fetchFromGitHub {
     owner = "scylladb";
     repo = "cqlsh-rs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-swilyE6culJzqwrMeL+zUhbK7eh4D2FASBUq7GGWDp4=";
+    hash = "sha256-ZLBMXFpjg+9PYnSKXoXmGEmKt3I23NdBddkGP7qZTOE=";
   };
 
-  cargoHash = "sha256-dLHziQjQ25xMSunPgXdDFfziONb7iIEhmx9FX4A8i6w=";
+  cargoHash = "sha256-A53V1jUpdhvX/+O9u1tseq3EnldClXLmScGuGgA+wK0=";
 
   __structuredAttrs = true;
 
