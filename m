From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boa: 0.21.1 -> 0.22
Date: Fri, 28 Aug 2026 21:34:03 +0000
Message-ID: <557520.patch.91b5d9a008ca@nixpkgs.nixlore.dev>
In-Reply-To: <557520@nixpkgs.nixlore.dev>
References: <557520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557520/commits/91b5d9a008ca69b3089a644969c3bcbff6c8c149
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boa/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/boa/package.nix b/pkgs/by-name/bo/boa/package.nix
index 1b507b8d9d82..8f6f45c2e1eb 100644
--- a/pkgs/by-name/bo/boa/package.nix
+++ b/pkgs/by-name/bo/boa/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "boa";
-  version = "0.21.1";
+  version = "0.22";
 
   src = fetchFromGitHub {
     owner = "boa-dev";
     repo = "boa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-APzbYaQ9DF7jpr7tRvF/RWpD3TTm/4pApFf4WNcQ9XU=";
+    hash = "sha256-DwuLNouuFO/hBBlXWx+DgHJ88A08JJm6GnNKhx3enkI=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-DcSTYNpoLWIy35dHUc52ASpmkzdCwDmDlY9fFKOfJpw=";
+  cargoHash = "sha256-EystGcIjJV/XsQgLJqCpY9wEv9XSOru+7+K6r8dzXV8=";
 
   # cargo-auditable fails on `dep:either`.
   auditable = false;
