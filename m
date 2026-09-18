From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/52] openshot-qt: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:34 +0000
Message-ID: <564645.patch.cbe3a5952268@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/cbe3a59522683886356e22578ae001ac56c55d77
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshot-qt/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openshot-qt/package.nix b/pkgs/by-name/op/openshot-qt/package.nix
index 1344bf74036e..ff1bc60b15fc 100644
--- a/pkgs/by-name/op/openshot-qt/package.nix
+++ b/pkgs/by-name/op/openshot-qt/package.nix
@@ -39,8 +39,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyside6
   ];
 
-  strictDeps = true;
-
   doCheck = false;
 
   dontWrapGApps = true;
