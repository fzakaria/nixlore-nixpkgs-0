From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] azurefox: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:33 +0000
Message-ID: <571869.patch.91479257646f@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/91479257646fcfcb70adb1bec9c031b710ee125f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurefox/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/az/azurefox/package.nix b/pkgs/by-name/az/azurefox/package.nix
index 4c46a8f7310b..9bc0abfb4d28 100644
--- a/pkgs/by-name/az/azurefox/package.nix
+++ b/pkgs/by-name/az/azurefox/package.nix
@@ -10,8 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.5.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "TacoRocket";
     repo = "AzureFox";
