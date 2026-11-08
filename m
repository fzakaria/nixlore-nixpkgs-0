From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/59] python3Packages.deltalake: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:32 +0000
Message-ID: <584769.patch.3247026ffe0e@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/3247026ffe0ec1e86dbb18d4e1945767648247f1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deltalake/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
index 0d5533027101..091ba6255ccb 100644
--- a/pkgs/development/python-modules/deltalake/default.nix
+++ b/pkgs/development/python-modules/deltalake/default.nix
@@ -39,7 +39,6 @@ buildPythonPackage (finalAttrs: {
   pname = "deltalake";
   version = "1.6.6";
   pyproject = true;
-  __structuredAttrs = true;
 
   # The GitHub repository does not ship a Cargo.lock
   src = fetchPypi {
