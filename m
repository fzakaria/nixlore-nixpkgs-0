From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nil: 2025-06-13 -> 2026-07-23
Date: Thu, 23 Jul 2026 08:31:36 +0000
Message-ID: <544806.patch.3f4d020c897c@nixpkgs.nixlore.dev>
In-Reply-To: <544806@nixpkgs.nixlore.dev>
References: <544806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544806/commits/3f4d020c897c7541e1d798800265b3601a92d8bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nil/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nil/package.nix b/pkgs/by-name/ni/nil/package.nix
index 1cb2324dae1f..1df0684af385 100644
--- a/pkgs/by-name/ni/nil/package.nix
+++ b/pkgs/by-name/ni/nil/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nil";
-  version = "2025-06-13";
+  version = "2026-07-23";
 
   src = fetchFromGitHub {
     owner = "oxalica";
     repo = "nil";
     rev = finalAttrs.version;
-    hash = "sha256-oxvVAFUO9husnRk6XZcLFLjLWL9z0pW25Fk6kVKwt1c=";
+    hash = "sha256-upJVI2pq9sOKgF2AILt8l6O4/3GNcMtT/s0rmnbO5UA=";
   };
 
-  cargoHash = "sha256-OZIajxv8xNfCGalVw/FUAwWdQzPqfGuDoeRg2E2RR7s=";
+  cargoHash = "sha256-ZyTrxGX0mRdskxp4o5ssDCyZzNn36rIgP9fDaA1fDws=";
 
   nativeBuildInputs = [ nix ];
 
