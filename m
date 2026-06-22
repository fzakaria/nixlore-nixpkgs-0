From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausweisapp: 2.5.1 -> 2.5.3
Date: Mon, 22 Jun 2026 11:50:41 +0000
Message-ID: <534228.patch.2f307a3370df@nixpkgs.nixlore.dev>
In-Reply-To: <534228@nixpkgs.nixlore.dev>
References: <534228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534228/commits/2f307a3370dfcec78172271e1cce61dbf6e85ce6
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Governikus/AusweisApp/releases/tag/2.5.3
Diff: https://github.com/Governikus/AusweisApp/compare/2.5.1...2.5.3
---
 pkgs/by-name/au/ausweisapp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/ausweisapp/package.nix b/pkgs/by-name/au/ausweisapp/package.nix
index 1392c62ec91e..b2c982e2e148 100644
--- a/pkgs/by-name/au/ausweisapp/package.nix
+++ b/pkgs/by-name/au/ausweisapp/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausweisapp";
-  version = "2.5.1";
+  version = "2.5.3";
 
   src = fetchFromGitHub {
     owner = "Governikus";
     repo = "AusweisApp2";
     rev = finalAttrs.version;
-    hash = "sha256-R+2swDzIHlgE0kVonoYQih8r8p38RN7bqkbb+WB1hCc=";
+    hash = "sha256-pr41KbejZCOvfXH2uHO5MA/VklSNU38EL6AgznvGqeY=";
   };
 
   postPatch = ''
