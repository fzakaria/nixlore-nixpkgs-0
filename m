From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/48] scmpuff: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:36 +0000
Message-ID: <571819.patch.24e18769f1a3@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/24e18769f1a392e8e000284b04d06c79901a38ca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scmpuff/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sc/scmpuff/package.nix b/pkgs/by-name/sc/scmpuff/package.nix
index ee013caf46f4..086f401c6861 100644
--- a/pkgs/by-name/sc/scmpuff/package.nix
+++ b/pkgs/by-name/sc/scmpuff/package.nix
@@ -43,8 +43,6 @@ buildGoModule (finalAttrs: {
     which
   ];
 
-  strictDeps = true;
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
