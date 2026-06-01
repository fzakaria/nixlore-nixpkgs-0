From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-secrets: 12.3 -> 13.0.1
Date: Mon, 01 Jun 2026 16:51:52 +0000
Message-ID: <526786.patch.3b0598c6db53@nixpkgs.nixlore.dev>
In-Reply-To: <526786@nixpkgs.nixlore.dev>
References: <526786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526786/commits/3b0598c6db53781597b36c5b2e065356e6e240e2
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/World/secrets/-/blob/13.0.1/CHANGELOG.md

diff: https://gitlab.gnome.org/World/secrets/-/compare/12.3...13.0.1
---
 pkgs/by-name/gn/gnome-secrets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-secrets/package.nix b/pkgs/by-name/gn/gnome-secrets/package.nix
index 09630455f5fd..3e274dd0dda7 100644
--- a/pkgs/by-name/gn/gnome-secrets/package.nix
+++ b/pkgs/by-name/gn/gnome-secrets/package.nix
@@ -23,7 +23,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gnome-secrets";
-  version = "12.3";
+  version = "13.0.1";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -31,7 +31,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "secrets";
     tag = finalAttrs.version;
-    hash = "sha256-ypkzswfX/qdVtMja2oky8Gein2BO1gzDvjbtcd3Javc=";
+    hash = "sha256-xv1pKir+M2J4LPYTYEApRVsQEbnQUUhbKxf166YSTII=";
   };
 
   postPatch = ''
