From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.starlark: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:45 +0000
Message-ID: <572961.patch.4251a7dbdc7e@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/4251a7dbdc7e9c8d9a9404ea340446902320c765
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starlark/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/starlark/default.nix b/pkgs/development/python-modules/starlark/default.nix
index 3762afeb60a8..408615be0a39 100644
--- a/pkgs/development/python-modules/starlark/default.nix
+++ b/pkgs/development/python-modules/starlark/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage (finalAttrs: {
   pname = "starlark";
   version = "0.5.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dbohdan";
