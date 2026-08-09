From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ao3downloader: remove explicit pythonImportsCheckHook
Date: Sun, 09 Aug 2026 10:53:53 +0000
Message-ID: <550739.patch.5d9cc5faca07@nixpkgs.nixlore.dev>
In-Reply-To: <550739@nixpkgs.nixlore.dev>
References: <550739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550739/commits/5d9cc5faca07222c6381088755c33e1e8bb2b763
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is automatically included by buildPythonApplication.
---
 pkgs/by-name/ao/ao3downloader/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ao/ao3downloader/package.nix b/pkgs/by-name/ao/ao3downloader/package.nix
index 87806a817ffa..95e7ca6f86fd 100644
--- a/pkgs/by-name/ao/ao3downloader/package.nix
+++ b/pkgs/by-name/ao/ao3downloader/package.nix
@@ -45,7 +45,6 @@ python312Packages.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = with python312Packages; [
     pytestCheckHook
     syrupy
-    pythonImportsCheckHook
   ];
 
   meta = {
