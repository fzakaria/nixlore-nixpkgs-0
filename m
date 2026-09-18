From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] vapor: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:52:57 +0000
Message-ID: <564651.patch.cbfa4ef94220@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/cbfa4ef942207b93d2516b64be5d12fe9e225b92
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapor/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
index 76b9f3e30134..e6d7a7de79dc 100644
--- a/pkgs/by-name/va/vapor/package.nix
+++ b/pkgs/by-name/va/vapor/package.nix
@@ -12,7 +12,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "vapor";
   version = "0.1.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Kalkaro";
