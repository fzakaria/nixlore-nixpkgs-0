From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.crytic-compile: enable __structuredAttrs
Date: Sun, 14 Jun 2026 20:46:35 +0000
Message-ID: <531784.patch.b4812f10fffa@nixpkgs.nixlore.dev>
In-Reply-To: <531784@nixpkgs.nixlore.dev>
References: <531784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531784/commits/b4812f10fffa97a1c7e1de4c2149d2f47fc8268b
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crytic-compile/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
index 75e8ba18b130..57743194da64 100644
--- a/pkgs/development/python-modules/crytic-compile/default.nix
+++ b/pkgs/development/python-modules/crytic-compile/default.nix
@@ -14,6 +14,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.4.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "crytic";
     repo = "crytic-compile";
