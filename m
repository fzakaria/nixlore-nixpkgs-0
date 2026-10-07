From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aclpubcheck: remove redundant strictDeps
Date: Wed, 07 Oct 2026 15:48:52 +0000
Message-ID: <571374.patch.9cfef48b05f2@nixpkgs.nixlore.dev>
In-Reply-To: <571374@nixpkgs.nixlore.dev>
References: <571374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571374/commits/9cfef48b05f23c9976c53e77284dc47d36368087
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonApplication already sets strictDeps.
---
 pkgs/by-name/ac/aclpubcheck/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ac/aclpubcheck/package.nix b/pkgs/by-name/ac/aclpubcheck/package.nix
index 48cfd29f5d01..a7da380bbe13 100644
--- a/pkgs/by-name/ac/aclpubcheck/package.nix
+++ b/pkgs/by-name/ac/aclpubcheck/package.nix
@@ -17,7 +17,6 @@ python3Packages.buildPythonApplication {
     hash = "sha256-s9kegTZOZEgGx0Yj8jOfzAyjyy1EuabOybMDBoodRvo=";
   };
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   build-system = with python3Packages; [
