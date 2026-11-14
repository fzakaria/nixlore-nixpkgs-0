From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mgmt: fix build with Go 1.26
Date: Sat, 14 Nov 2026 22:03:16 +0000
Message-ID: <588373.patch.1fe2e9ed55a0@nixpkgs.nixlore.dev>
In-Reply-To: <588373@nixpkgs.nixlore.dev>
References: <588373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588373/commits/1fe2e9ed55a0033950ca8d180d816a6484dc3c0e
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/mg/mgmt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mg/mgmt/package.nix b/pkgs/by-name/mg/mgmt/package.nix
index 3928b2ed0c49..6a179d3e30e0 100644
--- a/pkgs/by-name/mg/mgmt/package.nix
+++ b/pkgs/by-name/mg/mgmt/package.nix
@@ -1,6 +1,6 @@
 {
   augeas,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   gotools,
   lib,
@@ -10,7 +10,7 @@
   pkg-config,
   ragel,
 }:
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "mgmt";
   version = "1.1.0";
 
