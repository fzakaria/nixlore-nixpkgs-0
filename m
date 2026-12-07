From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo-rs: 0.2.15 -> 0.2.16
Date: Mon, 07 Dec 2026 20:40:29 +0000
Message-ID: <598920.patch.726cfda2703f@nixpkgs.nixlore.dev>
In-Reply-To: <598920@nixpkgs.nixlore.dev>
References: <598920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598920/commits/726cfda2703f374e5d17a363c6415bd483e10a34
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/trifectatechfoundation/sudo-rs/releases/tag/v0.2.16
Diff: https://github.com/trifectatechfoundation/sudo-rs/compare/v0.2.15...v0.2.16
(cherry picked from commit 723881e4b4fbde4970e420343a0c24f54ec08278)
---
 pkgs/by-name/su/sudo-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
index cb2df6acdda6..3ac55f527407 100644
--- a/pkgs/by-name/su/sudo-rs/package.nix
+++ b/pkgs/by-name/su/sudo-rs/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sudo-rs";
-  version = "0.2.15";
+  version = "0.2.16";
 
   src = fetchFromGitHub {
     owner = "trifectatechfoundation";
     repo = "sudo-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3uuBoFfhnwUCpoxkvv4chd4+i7bD81QSbAQE7iqgucE=";
+    hash = "sha256-Cw58mZPZoXv3kwT/f/dYjgPFm+ja0vqdljzhszXaSJg=";
   };
 
-  cargoHash = "sha256-9dnMiCrMkV+5oy6MdLjuR26dp1vPj8aSETWJk9+b5sk=";
+  cargoHash = "sha256-W/NifbnBqArhyNTX79aRPr0xhy1GstU/Y9Ca528cJE4=";
 
   nativeBuildInputs = [ installShellFiles ];
 
