From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/49] python3Packages.openai: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:39 +0000
Message-ID: <575230.patch.255f79b972fe@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/255f79b972fe3fdcabbff372ec784f3f3944d823
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 9c17cc39c7ac..81c620595302 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -43,7 +43,6 @@ buildPythonPackage (finalAttrs: {
   pname = "openai";
   version = "3.14.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "openai";
