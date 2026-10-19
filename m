From: "moversity" <148445403+moversity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autotiling-rs: 0.2.0 -> 0.2.1
Date: Mon, 19 Oct 2026 07:53:25 +0000
Message-ID: <575871.patch.aedd01dd6e8f@nixpkgs.nixlore.dev>
In-Reply-To: <575871@nixpkgs.nixlore.dev>
References: <575871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575871/commits/aedd01dd6e8f0f852317d01eb23c2d3b961dfe04
X-GitHub-Login: moversity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotiling-rs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autotiling-rs/package.nix b/pkgs/by-name/au/autotiling-rs/package.nix
index 32fa2a0413aa..53d40f6ba133 100644
--- a/pkgs/by-name/au/autotiling-rs/package.nix
+++ b/pkgs/by-name/au/autotiling-rs/package.nix
@@ -6,13 +6,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "autotiling-rs";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "ammgws";
     repo = "autotiling-rs";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-PuWSS2676IGmbjhiMEpHiOPfOoXyqNEQSbb6pd6FUHc=";
+    sha256 = "sha256-/lJ2lV4gA43Wd49GcDnP5XqJfRZfVX2n7KhlNdA+HtY=";
   };
 
   cargoHash = "sha256-E+nn6rMbj1FzN0bl5jX3YnSHotSaXZGp3AdZuGlziv0=";
