From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] daktari: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:51 +0000
Message-ID: <571869.patch.ace8094ae999@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/ace8094ae999d729c8ba55bd6353c9cb2fa1628e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daktari/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/da/daktari/package.nix b/pkgs/by-name/da/daktari/package.nix
index 683cac0b5007..144e4bf76952 100644
--- a/pkgs/by-name/da/daktari/package.nix
+++ b/pkgs/by-name/da/daktari/package.nix
@@ -9,7 +9,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "daktari";
   version = "0.0.357";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "genio-learn";
