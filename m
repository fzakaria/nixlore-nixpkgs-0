From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/52] cfclient: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:14 +0000
Message-ID: <564645.patch.4f4add1ce0d7@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/4f4add1ce0d7f18e229531c35e480af564a0ced1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfclient/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfclient/package.nix b/pkgs/by-name/cf/cfclient/package.nix
index 1c96940a044f..259371cfb202 100644
--- a/pkgs/by-name/cf/cfclient/package.nix
+++ b/pkgs/by-name/cf/cfclient/package.nix
@@ -17,8 +17,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-+3RZRShELL2iXxz95eRhK5UPp5NZ1yJO4NDlZ7cDTjI=";
   };
 
-  strictDeps = true;
-
   buildInputs = [
     qt6.qtbase
   ];
