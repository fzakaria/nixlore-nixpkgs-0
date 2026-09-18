From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/52] apparmor-utils: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:09 +0000
Message-ID: <564645.patch.ce96a68755e1@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/ce96a68755e1100796f339c14485a047efcc1c65
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apparmor-utils/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ap/apparmor-utils/package.nix b/pkgs/by-name/ap/apparmor-utils/package.nix
index 3ec57fde8ebe..8dc2258a0594 100644
--- a/pkgs/by-name/ap/apparmor-utils/package.nix
+++ b/pkgs/by-name/ap/apparmor-utils/package.nix
@@ -36,7 +36,6 @@ python3Packages.buildPythonApplication {
   '');
 
   pyproject = false;
-  strictDeps = true;
 
   doCheck = true;
 
