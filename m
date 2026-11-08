From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/59] python3Packages.fla-core: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:35 +0000
Message-ID: <584769.patch.b4a79c6605ab@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/b4a79c6605ab78adee150324600149840a782a5d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fla-core/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/fla-core/default.nix b/pkgs/development/python-modules/fla-core/default.nix
index fea47539016f..6ef49fc2e6e8 100644
--- a/pkgs/development/python-modules/fla-core/default.nix
+++ b/pkgs/development/python-modules/fla-core/default.nix
@@ -23,7 +23,6 @@ buildPythonPackage (finalAttrs: {
   pname = "fla-core";
   version = "0.6.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fla-org";
