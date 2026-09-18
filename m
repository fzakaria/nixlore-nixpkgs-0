From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] python3Packages.brei: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:52:59 +0000
Message-ID: <564651.patch.add929451740@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/add929451740ba7c366006dd61a477800f461b6b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brei/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/brei/default.nix b/pkgs/development/python-modules/brei/default.nix
index b725a689ffdc..733899f54d07 100644
--- a/pkgs/development/python-modules/brei/default.nix
+++ b/pkgs/development/python-modules/brei/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage (finalAttrs: {
   pname = "brei";
   version = "0.2.4";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "entangled";
