From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausweisapp: 2.5.3 -> 2.5.4
Date: Wed, 15 Jul 2026 11:42:56 +0000
Message-ID: <542208.patch.d14ec64548c4@nixpkgs.nixlore.dev>
In-Reply-To: <542208@nixpkgs.nixlore.dev>
References: <542208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542208/commits/d14ec64548c403f0105987a2fc03c152b7f2ca28
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Governikus/AusweisApp/releases/tag/2.5.4
Diff: https://github.com/Governikus/AusweisApp/compare/2.5.3...2.5.4
---
 pkgs/by-name/au/ausweisapp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/ausweisapp/package.nix b/pkgs/by-name/au/ausweisapp/package.nix
index 02c0b05123f4..9a610a0684bd 100644
--- a/pkgs/by-name/au/ausweisapp/package.nix
+++ b/pkgs/by-name/au/ausweisapp/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausweisapp";
-  version = "2.5.3";
+  version = "2.5.4";
 
   src = fetchFromGitHub {
     owner = "Governikus";
     repo = "AusweisApp";
     rev = finalAttrs.version;
-    hash = "sha256-pr41KbejZCOvfXH2uHO5MA/VklSNU38EL6AgznvGqeY=";
+    hash = "sha256-y9F/dQZHbUFDRZDpdGtNCjTIypS2l4XJLbUZHjliEDA=";
   };
 
   postPatch = ''
