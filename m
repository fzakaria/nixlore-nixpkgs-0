From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/49] exo: remove redundant __structuredAttrs
Date: Sat, 17 Oct 2026 12:31:55 +0000
Message-ID: <575230.patch.1deb4396ca8a@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/1deb4396ca8af89171f71bf920842898ffee7770
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 21ac190c99f0..4740b5dd20dd 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -77,7 +77,6 @@ in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "exo";
   pyproject = true;
-  __structuredAttrs = true;
 
   inherit version src;
 
