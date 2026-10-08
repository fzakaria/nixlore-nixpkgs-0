From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] bandcampsync: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:35 +0000
Message-ID: <571869.patch.698f809c427f@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/698f809c427f57ce496c74c9c810c44f6cb01351
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bandcampsync/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ba/bandcampsync/package.nix b/pkgs/by-name/ba/bandcampsync/package.nix
index 3a598bfd55bf..a14582fe0956 100644
--- a/pkgs/by-name/ba/bandcampsync/package.nix
+++ b/pkgs/by-name/ba/bandcampsync/package.nix
@@ -9,8 +9,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "0.8.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "meeb";
     repo = "bandcampsync";
