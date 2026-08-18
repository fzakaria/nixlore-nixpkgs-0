From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-08-12 -> 2026-08-18
Date: Tue, 18 Aug 2026 14:02:35 +0000
Message-ID: <553931.patch.6175b157323d@nixpkgs.nixlore.dev>
In-Reply-To: <553931@nixpkgs.nixlore.dev>
References: <553931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553931/commits/6175b157323ddb64b25de14fe1eda4e39d913ec6
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index b688d782fdad..befa6504bdd5 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-08-12";
+  version = "2026-08-18";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-hVJa7bvd6fPVYNuYqVYIpfxcHyeDWQzMDJWH8blyrvw=";
+    hash = "sha256-gXSm82ez4WmWfe5nT9f7rlM2z0M5n5APotIzpNzq/BY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
