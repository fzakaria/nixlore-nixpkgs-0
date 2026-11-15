From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mchprs: 0.5.2 -> 0.5.3
Date: Sun, 15 Nov 2026 14:05:29 +0000
Message-ID: <588609.patch.25c3751b5e72@nixpkgs.nixlore.dev>
In-Reply-To: <588609@nixpkgs.nixlore.dev>
References: <588609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588609/commits/25c3751b5e729e5b252d3e5fd00577fd966cc643
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mchprs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mchprs/package.nix b/pkgs/by-name/mc/mchprs/package.nix
index b154a224fed4..61d5ede05597 100644
--- a/pkgs/by-name/mc/mchprs/package.nix
+++ b/pkgs/by-name/mc/mchprs/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mchprs";
-  version = "0.5.2";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "MCHPR";
     repo = "MCHPRS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aNzHk2oaULADTr76ANjpKy0+aiP87MPkXmeiF9s57WE=";
+    hash = "sha256-glAJtm0hIQHBdm0O70DVVM/RjdMOGNsD3Zytin8Uxa8=";
   };
 
-  cargoHash = "sha256-AklIFznwlY52CTDCcQwuedcoEOq3eegZfM37sAGwaOw=";
+  cargoHash = "sha256-n7LWU76nz8c69XBUa38gRfS6/t9bBcGHtf+hDAAweAg=";
 
   nativeBuildInputs = [
     pkg-config
