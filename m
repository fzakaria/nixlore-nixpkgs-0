From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-10-25 -> sdk-v0.0.5-unstable-2026-10-25
Date: Sun, 25 Oct 2026 19:51:24 +0000
Message-ID: <578960.patch.19179024045e@nixpkgs.nixlore.dev>
In-Reply-To: <578960@nixpkgs.nixlore.dev>
References: <578960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578960/commits/19179024045ea5312a4a15eed313b2417edbe767
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anomalyco/models.dev/compare/b7ea0f2912b64f9d486a382aa2923279283fc8c0..205c4d569b6670625f845d018429847f5dea7e3e

Fixes the hash mismatch between platforms.
---
 pkgs/by-name/mo/models-dev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index b487fb3551e1..5050662b9deb 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "b7ea0f2912b64f9d486a382aa2923279283fc8c0";
-    hash = "sha256-feTlt/WmSKbG31jmyQH5Ci8fcnrQpIhxsc6iCISZwhU=";
+    rev = "205c4d569b6670625f845d018429847f5dea7e3e";
+    hash = "sha256-iN5qc/t6gDfCP7KFsSXC/lxQTYcEBX+RnxbEemw8Ctg=";
   };
 
   node_modules = node_modules finalAttrs;
