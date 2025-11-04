From: "Giang (Zach) Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Add reason for disabling tests
Date: Tue, 04 Nov 2025 01:14:24 +0000
Message-ID: <458304.patch.4e195c6aac50@nixpkgs.nixlore.dev>
In-Reply-To: <458304@nixpkgs.nixlore.dev>
References: <458304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458304/commits/4e195c6aac50e08439028ac6529802b48a90d8fb
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rl/rlib-rig/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rl/rlib-rig/package.nix b/pkgs/by-name/rl/rlib-rig/package.nix
index faab1003a7ce..41a9f4dc4b4f 100644
--- a/pkgs/by-name/rl/rlib-rig/package.nix
+++ b/pkgs/by-name/rl/rlib-rig/package.nix
@@ -18,6 +18,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-OXg9Xyv0L4KVQw5Gr6WRHeh4K6ozmj2//FPXVYaMhgU=";
 
+  # Testing requires additional dependencies not installable with Nix alone
   doCheck = false;
 
   meta = {
