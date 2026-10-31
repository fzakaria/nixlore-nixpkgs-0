From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.certbot: 5.6.0 -> 5.9.0
Date: Sat, 31 Oct 2026 22:05:49 +0000
Message-ID: <581554.patch.d65a87999d6f@nixpkgs.nixlore.dev>
In-Reply-To: <581554@nixpkgs.nixlore.dev>
References: <581554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581554/commits/d65a87999d6f2eabad60de698ed5b412964fa941
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/certbot/certbot/blob/v5.9.0/certbot/CHANGELOG.md
---
 pkgs/development/python-modules/certbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
index 446c88fa3358..fb2712c610bc 100644
--- a/pkgs/development/python-modules/certbot/default.nix
+++ b/pkgs/development/python-modules/certbot/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "certbot";
-  version = "5.6.0";
+  version = "5.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "certbot";
     repo = "certbot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-knaEk4bjC0cdnMiO4ENvaDm/i/3tn6ZOJPdyqJxLKOs=";
+    hash = "sha256-Josk4he121DjSNGgP3aZwN9lHsX3H3YaKvghTycXvm0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/certbot";
