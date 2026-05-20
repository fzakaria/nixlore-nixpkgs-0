From: "Yohann Boniface" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] crossplane: set __structuredAttrs
Date: Wed, 20 May 2026 19:54:52 +0000
Message-ID: <522354.patch.3d4036773fb2@nixpkgs.nixlore.dev>
In-Reply-To: <522354@nixpkgs.nixlore.dev>
References: <522354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522354/commits/3d4036773fb20369229ebc79129564db44020a9c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/development/python-modules/crossplane/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/crossplane/default.nix b/pkgs/development/python-modules/crossplane/default.nix
index e1cdbee5a46f..7593ca417249 100644
--- a/pkgs/development/python-modules/crossplane/default.nix
+++ b/pkgs/development/python-modules/crossplane/default.nix
@@ -10,6 +10,7 @@ buildPythonPackage (finalAttrs: {
   pname = "crossplane";
   version = "0.5.8";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "nginxinc";
