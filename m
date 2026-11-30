From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfcraft: 0.23.0 -> 0.23.1
Date: Mon, 30 Nov 2026 15:25:55 +0000
Message-ID: <595614.patch.4c4ea6344ab8@nixpkgs.nixlore.dev>
In-Reply-To: <595614@nixpkgs.nixlore.dev>
References: <595614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595614/commits/4c4ea6344ab84ff302de04038ed5476ec094447d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/storytold/pdfcraft/compare/v0.23.0...v0.23.1

Changelog: https://github.com/storytold/pdfcraft/releases/tag/v0.23.1
---
 pkgs/by-name/pd/pdfcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcraft/package.nix b/pkgs/by-name/pd/pdfcraft/package.nix
index f1cdad280a03..1ae01f57b988 100644
--- a/pkgs/by-name/pd/pdfcraft/package.nix
+++ b/pkgs/by-name/pd/pdfcraft/package.nix
@@ -35,16 +35,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pdfcraft";
-  version = "0.23.0";
+  version = "0.23.1";
 
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "pdfcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C94VWIgdomQXq5kUxhBwd2l+DFKcMWZeqm2+41RtAVo=";
+    hash = "sha256-2Qkuzall+VKonPWw3joFYtlVq/eri5hFhgS+avOeoPc=";
   };
 
-  cargoHash = "sha256-dnMmJ9VHPpo2nGcmTacZwOfsRFfqygum9Zi3B0+J8vY=";
+  cargoHash = "sha256-Lv0SSPqxq0lJE3zb0JCQKz1hSjnSThdxZnkqb54fO04=";
 
   # [[patch.unused]] entries in Cargo.toml (egui forks, krilla) break cargo --offline in the sandbox.
   postPatch = ''
