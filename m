From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serie: 0.11.0 -> 0.11.1
Date: Mon, 30 Nov 2026 09:11:46 +0000
Message-ID: <595476.patch.4800bf1c40cd@nixpkgs.nixlore.dev>
In-Reply-To: <595476@nixpkgs.nixlore.dev>
References: <595476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595476/commits/4800bf1c40cd98fe183f4f22341e46c80e256b29
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lusingander/serie/compare/v0.11.0...v0.11.1
---
 pkgs/by-name/se/serie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/serie/package.nix b/pkgs/by-name/se/serie/package.nix
index 3f30ca3bc18b..c0865e46e0bb 100644
--- a/pkgs/by-name/se/serie/package.nix
+++ b/pkgs/by-name/se/serie/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "serie";
-  version = "0.11.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "lusingander";
     repo = "serie";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LrdpRPpl9vcIKbNsw8mvj/fD7lKAJxnh947wMVQZ7IQ=";
+    hash = "sha256-mINFpSIDgIbUG1B+UvINMmrgm19I4oYclV+wphHXgLY=";
   };
 
-  cargoHash = "sha256-Ye9JXMAc0zBDChCsvkXCC5bVAHq+zxKLzkB198ui0nA=";
+  cargoHash = "sha256-yqT/AmuwmzkIIErpQiLphPpqF+DrcGEJd0QxITJE87M=";
 
   nativeCheckInputs = [ gitMinimal ];
 
