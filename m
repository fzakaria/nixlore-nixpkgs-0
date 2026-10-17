From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/49] python3Packages.pydantic-ai-harness: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:42 +0000
Message-ID: <575230.patch.3957ce1e9b14@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/3957ce1e9b14e89619afe7d76f53aef182b86418
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-ai-harness/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-ai-harness/default.nix b/pkgs/development/python-modules/pydantic-ai-harness/default.nix
index 6327ed55f576..e91dda0cf143 100644
--- a/pkgs/development/python-modules/pydantic-ai-harness/default.nix
+++ b/pkgs/development/python-modules/pydantic-ai-harness/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage (finalAttrs: {
   version = "2.54.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-ai";
