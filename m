From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/52] picard: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:37 +0000
Message-ID: <564645.patch.1e256cf5ab37@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/1e256cf5ab378e20ba5569f33c808f37c9dc4b1e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index ddcb9c1ec4a9..b1a88483fdec 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -25,7 +25,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "picard";
   version = "2.13.3";
   pyproject = true;
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
