From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/49] python3Packages.httpx2-pytest: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:32:02 +0000
Message-ID: <575230.patch.bc4ad393b76a@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/bc4ad393b76ad97ab004bae215af61285460fbf1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx2-pytest/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/httpx2-pytest/default.nix b/pkgs/development/python-modules/httpx2-pytest/default.nix
index 111f093e6be8..4663ceead684 100644
--- a/pkgs/development/python-modules/httpx2-pytest/default.nix
+++ b/pkgs/development/python-modules/httpx2-pytest/default.nix
@@ -21,7 +21,6 @@ buildPythonPackage (finalAttrs: {
   pname = "httpx2-pytest";
   version = "2.0.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "angryfoxx";
