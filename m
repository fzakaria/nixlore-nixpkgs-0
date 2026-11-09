From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomat: 2.15.0 -> 2.16.0
Date: Mon, 09 Nov 2026 01:18:15 +0000
Message-ID: <585210.patch.e9d929c2fe97@nixpkgs.nixlore.dev>
In-Reply-To: <585210@nixpkgs.nixlore.dev>
References: <585210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585210/commits/e9d929c2fe976a47fd12448dac13db40a07fe343
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tomat/package.nix b/pkgs/by-name/to/tomat/package.nix
index d1386a2beedb..664b40c332eb 100644
--- a/pkgs/by-name/to/tomat/package.nix
+++ b/pkgs/by-name/to/tomat/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tomat";
-  version = "2.15.0";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "jolars";
     repo = "tomat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HZvBCaZRWfjQjUXh5o3JnUUEkvvYaVHcCY7fI4Jv41g=";
+    hash = "sha256-NV5E9fmeriz0FUkssWt0FmaOEYTq/ZWCvgc36Avt/18=";
   };
 
-  cargoHash = "sha256-WXyaHVglRBTpw2M6hZmgNhDOToLmruxKRaNDTjKxVY8=";
+  cargoHash = "sha256-mafq7lFByOh4agC4ehvzjIGSh3H+XFK418y/pgTTyI8=";
 
   nativeBuildInputs = [
     pkg-config
