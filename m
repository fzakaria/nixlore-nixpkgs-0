From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prowler: 5.47.0 -> 5.48.0
Date: Sun, 08 Nov 2026 01:07:09 +0000
Message-ID: <584778.patch.38968d1c9fdf@nixpkgs.nixlore.dev>
In-Reply-To: <584778@nixpkgs.nixlore.dev>
References: <584778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584778/commits/38968d1c9fdf9d9c5df7a54c2c431d90050a30c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/5.48.0
---
 pkgs/by-name/pr/prowler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index bb0f6b2ed315..ba5154a1ce33 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "prowler";
-  version = "5.47.0";
+  version = "5.48.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     tag = finalAttrs.version;
-    hash = "sha256-vY/ZwWP1UVF2MdnfwQdu6SVhHh9ehOdYvak0FYv8jrI=";
+    hash = "sha256-46Ao6UU28Fqo/fz34G4A/XOjzJQlViLEAIfvlJxJHxU=";
   };
 
   postPatch = ''
