From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] ddev: 1.25.5 -> 1.25.6
Date: Wed, 25 Nov 2026 10:08:23 +0000
Message-ID: <592968.patch.61ad9dc66a8b@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/61ad9dc66a8b47387bfdddbe71918d9ba46b8b0d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a61683194b42790c1c020bacbaf507f3498ceec3)
---
 pkgs/by-name/dd/ddev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
index 4c98a8898fd6..1287aa22550d 100644
--- a/pkgs/by-name/dd/ddev/package.nix
+++ b/pkgs/by-name/dd/ddev/package.nix
@@ -20,13 +20,13 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "ddev";
-  version = "1.25.5";
+  version = "1.25.6";
 
   src = fetchFromGitHub {
     owner = "ddev";
     repo = "ddev";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nc361cyYVOWCTLh1YsAXSFL3zTcctaOLfUkNhvs0wlQ=";
+    hash = "sha256-d06qkO967YFRIhhiqYDFOpFIvFSfbrUqRTjRT9Nk0DU=";
   };
 
   postPatch = ''
