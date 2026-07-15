From: "Salva" <salva.hg01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] cosmic-files: 1.2.0 -> 1.3.0
Date: Wed, 15 Jul 2026 04:12:30 +0000
Message-ID: <542063.patch.e24dd8e47c60@nixpkgs.nixlore.dev>
In-Reply-To: <542063@nixpkgs.nixlore.dev>
References: <542063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542063/commits/e24dd8e47c602933ea8e05e2ce3ab55d9e120d9d
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-files/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
index b2c4a1676330..b5e186e00a20 100644
--- a/pkgs/by-name/co/cosmic-files/package.nix
+++ b/pkgs/by-name/co/cosmic-files/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-files";
-  version = "1.2.0";
+  version = "1.3.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-files";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-ZjV5HkVzDHH96OcaHSKKrTJdOSp3NqWHbLgtq/GOQ+M=";
+    hash = "sha256-PRTf+fKc2oGfJiuCalxhsF10yG4bhkkQJRoajQGKY2g=";
   };
 
-  cargoHash = "sha256-HWkuWaF2UP5brDW39nq1pn9Zp1XgEUToumuD4MmHhU8=";
+  cargoHash = "sha256-7t3Um6vv+xHyJ0e6D3BdwzsxBwQjZCvbrTddlrO1iwY=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
