From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vitess: 23.0.0 -> 23.0.3
Date: Fri, 27 Feb 2026 13:03:24 +0000
Message-ID: <494813.patch.e6133abf8859@nixpkgs.nixlore.dev>
In-Reply-To: <494813@nixpkgs.nixlore.dev>
References: <494813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494813/commits/e6133abf885901c2c3e3ddb0335cbba380ac5597
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/494765 / CVE-2026-27969
Fixes https://github.com/NixOS/nixpkgs/issues/494756 / CVE-2026-27965

Changes:
https://github.com/vitessio/vitess/releases/tag/v23.0.3
https://github.com/vitessio/vitess/blob/main/changelog/23.0/23.0.2/changelog.md
https://github.com/vitessio/vitess/blob/main/changelog/23.0/23.0.1/changelog.md
---
 pkgs/by-name/vi/vitess/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vitess/package.nix b/pkgs/by-name/vi/vitess/package.nix
index 1024dea0ad9c..4532cc40fa3c 100644
--- a/pkgs/by-name/vi/vitess/package.nix
+++ b/pkgs/by-name/vi/vitess/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vitess";
-  version = "23.0.0";
+  version = "23.0.3";
 
   src = fetchFromGitHub {
     owner = "vitessio";
     repo = "vitess";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gP++iix4jonsSgrAblhnT7XFCggCEMG7ve3GKTJuOoo=";
+    hash = "sha256-cLpVpdYpMzJX5Y4RBuUp2SbedBHiqG+SRu8Oh+dowFY=";
   };
 
-  vendorHash = "sha256-jwlIOfBuIi1D40p21jF3LJw508zrovw0ukXUn27Sb9U=";
+  vendorHash = "sha256-YhWa5eUeMCqmA+8Mi3lxQTSQ29xMpWWAb2BQPN1/+N8=";
 
   buildInputs = [ sqlite ];
 
