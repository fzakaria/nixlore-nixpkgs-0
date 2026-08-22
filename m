From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-08-13 -> sdk-v0.0.5-unstable-2026-08-22
Date: Sat, 22 Aug 2026 07:46:23 +0000
Message-ID: <555319.patch.61c591cb4f77@nixpkgs.nixlore.dev>
In-Reply-To: <555319@nixpkgs.nixlore.dev>
References: <555319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555319/commits/61c591cb4f77b0869336de4359cf425bacd9d1bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index c0dd3a2adef2..e4575e06d352 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-08-13";
+  version = "sdk-v0.0.5-unstable-2026-08-22";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "7ac862dc68caf19a58214dc9b0e6463ed641aeb0";
-    hash = "sha256-bPsBe/qIBRsKijdxqpYMSMG4sjXCkCOCe0IzIvSDo+g=";
+    rev = "2b7c941c54af865adee8373de9c10e175806ba28";
+    hash = "sha256-ACa4XtSMVcKMQ4Zsqg4RolboJKR3PRDDMI3LmoWsiaU=";
   };
 
   nativeBuildInputs = [ bun ];
