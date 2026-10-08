From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] credwolf: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:49 +0000
Message-ID: <571869.patch.dcc94de41457@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/dcc94de414578b9b0d13c3581be5bc2dd52034d6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/credwolf/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cr/credwolf/package.nix b/pkgs/by-name/cr/credwolf/package.nix
index 76587c47b9b5..efa79cb8c55c 100644
--- a/pkgs/by-name/cr/credwolf/package.nix
+++ b/pkgs/by-name/cr/credwolf/package.nix
@@ -10,8 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.2.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "StrongWind1";
     repo = "CredWolf";
