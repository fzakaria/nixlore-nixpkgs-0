From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cedar: build cedar-language-server
Date: Wed, 01 Jul 2026 14:03:59 +0000
Message-ID: <537443.patch.6e9a995c27df@nixpkgs.nixlore.dev>
In-Reply-To: <537443@nixpkgs.nixlore.dev>
References: <537443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537443/commits/6e9a995c27dfae350ce8af6f13674fe803448884
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cedar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ce/cedar/package.nix b/pkgs/by-name/ce/cedar/package.nix
index 252f7c957ea6..4d9aa40d3251 100644
--- a/pkgs/by-name/ce/cedar/package.nix
+++ b/pkgs/by-name/ce/cedar/package.nix
@@ -23,6 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [
     "--bin"
     "cedar"
+    "--bin"
+    "cedar-language-server"
   ];
 
   cargoTestFlags = finalAttrs.cargoBuildFlags;
