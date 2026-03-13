From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitleaks: 8.30.0 -> 8.30.1
Date: Fri, 13 Mar 2026 12:23:39 +0000
Message-ID: <499535.patch.7e53a44583ba@nixpkgs.nixlore.dev>
In-Reply-To: <499535@nixpkgs.nixlore.dev>
References: <499535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499535/commits/7e53a44583ba5c3948ed4bd8c7cab2c88a8f06d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gitleaks/gitleaks/compare/v8.30.0...v8.30.1

Changelog: https://github.com/gitleaks/gitleaks/releases/tag/v8.30.1
---
 pkgs/by-name/gi/gitleaks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitleaks/package.nix b/pkgs/by-name/gi/gitleaks/package.nix
index d4bb56aa35f4..865eec358be7 100644
--- a/pkgs/by-name/gi/gitleaks/package.nix
+++ b/pkgs/by-name/gi/gitleaks/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "gitleaks";
-  version = "8.30.0";
+  version = "8.30.1";
 
   src = fetchFromGitHub {
     owner = "gitleaks";
     repo = "gitleaks";
     tag = "v${version}";
-    hash = "sha256-nCalZlKvH3d75GKo3Qr5580kG77A2zTvsddLElYwZ8A=";
+    hash = "sha256-PpMquYyXNN6KFwN/efY5+gr+4IhSKPoAy2M/rcqfW5k=";
   };
 
   vendorHash = "sha256-whJtl34dNltH/dk9qWSThcCYXC0x9PzbAUOO97Int+k=";
