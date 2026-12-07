From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffet: 2.11.8 -> 2.11.10
Date: Mon, 07 Dec 2026 09:27:01 +0000
Message-ID: <598673.patch.d64a0b73f4c0@nixpkgs.nixlore.dev>
In-Reply-To: <598673@nixpkgs.nixlore.dev>
References: <598673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598673/commits/d64a0b73f4c06beda03745dba63b18e1410cb8c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4f3eaa29c640fb277d9223e88afde29ac18e4746)
---
 pkgs/by-name/mu/muffet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/muffet/package.nix b/pkgs/by-name/mu/muffet/package.nix
index cb11b3cedb5b..d8c39d9419d4 100644
--- a/pkgs/by-name/mu/muffet/package.nix
+++ b/pkgs/by-name/mu/muffet/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "muffet";
-  version = "2.11.8";
+  version = "2.11.10";
 
   src = fetchFromGitHub {
     owner = "raviqqe";
     repo = "muffet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UQwT8oil23hDXSkCKchcxM9+i5zf7Vdoz7bWugPvswA=";
+    hash = "sha256-DsOEPFfNLb6q5tKINmjO4uJb//i3RbcMIci3xOizky0=";
   };
 
-  vendorHash = "sha256-/tiIh5WT22mEo+N8UpWCGyIgPo0L1dLy9MojH2ShP9c=";
+  vendorHash = "sha256-c8EOQpi+b+/ywSlq+KlV/yylPY0eLTLnoRYhLssHiaw=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
