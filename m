From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-08-11 -> sdk-v0.0.5-unstable-2026-08-13
Date: Thu, 13 Aug 2026 03:12:35 +0000
Message-ID: <552102.patch.3f7fba0bc2c8@nixpkgs.nixlore.dev>
In-Reply-To: <552102@nixpkgs.nixlore.dev>
References: <552102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552102/commits/3f7fba0bc2c87040d97adfe1a362fa3fb6a507ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index b644a16bd0d9..c0dd3a2adef2 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-08-11";
+  version = "sdk-v0.0.5-unstable-2026-08-13";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "4abaeb87f8c672300eb65e050d6ffc41b1d4046b";
-    hash = "sha256-ttfFpm/0hdBgCS920wf8f4ydW9UGj96SDlrP4WnwZT4=";
+    rev = "7ac862dc68caf19a58214dc9b0e6463ed641aeb0";
+    hash = "sha256-bPsBe/qIBRsKijdxqpYMSMG4sjXCkCOCe0IzIvSDo+g=";
   };
 
   nativeBuildInputs = [ bun ];
