From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/49] codechecker-unwrapped: remove redundant __structuredAttrs
Date: Sat, 17 Oct 2026 12:31:53 +0000
Message-ID: <575230.patch.982c1a00cc7e@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/982c1a00cc7ef47cc51523405a452c70c483e18e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codechecker-unwrapped/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/codechecker-unwrapped/package.nix b/pkgs/by-name/co/codechecker-unwrapped/package.nix
index c3035619cd26..04b501853b84 100644
--- a/pkgs/by-name/co/codechecker-unwrapped/package.nix
+++ b/pkgs/by-name/co/codechecker-unwrapped/package.nix
@@ -11,8 +11,6 @@ python313Packages.buildPythonApplication (finalAttrs: {
   version = "6.29.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "codechecker";
