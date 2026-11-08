From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/59] hindsight-api-slim: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:14 +0000
Message-ID: <584769.patch.050e75392540@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/050e75392540204e459a1bd3813b149f86f8ae29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hindsight-api-slim/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/hi/hindsight-api-slim/package.nix b/pkgs/by-name/hi/hindsight-api-slim/package.nix
index 2790daaf04ba..2ac6220491dc 100644
--- a/pkgs/by-name/hi/hindsight-api-slim/package.nix
+++ b/pkgs/by-name/hi/hindsight-api-slim/package.nix
@@ -17,7 +17,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "hindsight-api-slim";
   version = "1.1.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "vectorize-io";
