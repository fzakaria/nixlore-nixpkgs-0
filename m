From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyobjus: fix __structuredAttrs typo
Date: Tue, 16 Jun 2026 20:24:43 +0000
Message-ID: <532451.patch.763b4cc1777c@nixpkgs.nixlore.dev>
In-Reply-To: <532451@nixpkgs.nixlore.dev>
References: <532451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532451/commits/763b4cc1777c3258e55516e045cfb57eaaf5f4e2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/pyobjus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyobjus/default.nix b/pkgs/development/python-modules/pyobjus/default.nix
index 7ad8bd677dd1..29438e2effd4 100644
--- a/pkgs/development/python-modules/pyobjus/default.nix
+++ b/pkgs/development/python-modules/pyobjus/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
   pname = "pyobjus";
   version = "1.2.4";
   pyproject = true;
-  __structureAttrs = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kivy";
