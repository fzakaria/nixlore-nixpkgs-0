From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nps: 0.2.9 -> 0.2.12
Date: Tue, 09 Dec 2025 16:11:37 +0000
Message-ID: <469327.patch.35c3b2bf587f@nixpkgs.nixlore.dev>
In-Reply-To: <469327@nixpkgs.nixlore.dev>
References: <469327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469327/commits/35c3b2bf587f6667c21c54c29fdea378974ae742
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OleMussmann/nps/compare/v0.2.9...v0.2.12

Changelog: https://github.com/OleMussmann/nps/releases/tag/v0.2.12
(cherry picked from commit cfdead038ff77623aa04bb8b276b1a7724ccae48)
---
 pkgs/by-name/np/nps/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
index a2dda54bc07c..df9afac22584 100644
--- a/pkgs/by-name/np/nps/package.nix
+++ b/pkgs/by-name/np/nps/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nps";
-  version = "0.2.9";
+  version = "0.2.12";
 
   src = fetchFromGitHub {
     owner = "OleMussmann";
     repo = "nps";
     tag = "v${version}";
-    hash = "sha256-q/PkigsNAI7MCmeDFBMGuZJFXVL95pQCNOVhNvBH9dc=";
+    hash = "sha256-kOVpn13lJYeO/99e39c0wbe7qcKHyMj5v4prBtZ3N7s=";
   };
 
-  cargoHash = "sha256-MThyvhzZXRM4l0K8csLDldMVKiDxKZ5EIFATGVpGpVc=";
+  cargoHash = "sha256-dJA9fOU06txPAx5kMl7aGoFeKo7UXqB7X+viUfJqG/M=";
 
   nativeCheckInputs = [ nix ];
 
