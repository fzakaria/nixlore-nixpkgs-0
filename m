From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] faust2: fix sema-unused-def-lambda-witharg-formal
Date: Tue, 19 May 2026 13:12:17 +0000
Message-ID: <521940.patch.76cc0d3ee9ae@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/76cc0d3ee9aef2152fd4004a1daad139fba9498f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faust2/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fa/faust2/package.nix b/pkgs/by-name/fa/faust2/package.nix
index 60296db0ac76..683267366207 100644
--- a/pkgs/by-name/fa/faust2/package.nix
+++ b/pkgs/by-name/fa/faust2/package.nix
@@ -224,7 +224,6 @@ let
   # propagatedBuildInputs.
   wrapWithBuildEnv =
     {
-      baseName,
       propagatedBuildInputs ? [ ],
       ...
     }@args:
@@ -275,7 +274,6 @@ let
   # The build input 'faust' is automatically added to the PATH.
   wrap =
     {
-      baseName,
       runtimeInputs ? [ ],
       ...
     }@args:
