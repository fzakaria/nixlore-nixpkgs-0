From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpauth: 2.6.5 -> 3.0.1
Date: Sun, 11 Oct 2026 04:48:23 +0000
Message-ID: <572690.patch.f5bb2bb6147c@nixpkgs.nixlore.dev>
In-Reply-To: <572690@nixpkgs.nixlore.dev>
References: <572690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572690/commits/f5bb2bb6147c4775ee9748cc4109b1d7f7a2b0ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpauth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index 8fde45e7e549..d12e93270131 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -14,19 +14,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gpauth";
-  version = "2.6.5";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "yuezk";
     repo = "GlobalProtect-openconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WCCSd20qkDtJ88ru+ufFZrNQZSKkCzYo5fZpbB7Sn7o=";
+    hash = "sha256-kqJrrMxGuSrQ/AMlfGfKvciF7WGln5I3O8Vwpdr0fnw=";
     fetchSubmodules = true;
   };
 
   buildAndTestSubdir = "apps/gpauth";
 
-  cargoHash = "sha256-6+x5SRQHIchtkdYZAZl+b28hMCaiQHrp9i3tMsN3DhE=";
+  cargoHash = "sha256-oEHQDGb3qAmNK9ZXM8Ez0U5oFYkMC/wO40Hrrletvhg=";
 
   nativeBuildInputs = [
     perl
