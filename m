From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] metaphlan: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:52:53 +0000
Message-ID: <564651.patch.102a1004eb5a@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/102a1004eb5a28f7dd47b2cc421e170e02e2d4b2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metaphlan/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
index 26e27de3668a..a9df3f30ee9a 100644
--- a/pkgs/by-name/me/metaphlan/package.nix
+++ b/pkgs/by-name/me/metaphlan/package.nix
@@ -10,7 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "metaphlan";
   version = "4.2.4";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "biobakery";
