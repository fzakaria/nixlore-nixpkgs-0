From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum: 4.8.3 -> 4.8.4
Date: Mon, 23 Nov 2026 05:17:08 +0000
Message-ID: <591969.patch.409c97abf016@nixpkgs.nixlore.dev>
In-Reply-To: <591969@nixpkgs.nixlore.dev>
References: <591969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591969/commits/409c97abf016828236d87f95e80821e58d36eb05
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/spesmilo/electrum/blob/4.8.4/RELEASE-NOTES
Diff: https://github.com/spesmilo/electrum/compare/4.8.3...4.8.4

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/applications/misc/electrum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index debd70b8af71..267b60f07281 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -14,12 +14,12 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "electrum";
-  version = "4.8.3";
+  version = "4.8.4";
   pyproject = true;
 
   src = fetchurl {
     url = "https://download.electrum.org/${finalAttrs.version}/Electrum-${finalAttrs.version}.tar.gz";
-    hash = "sha256-30H6guV59yCjhZv/neCd2Yu5MHmwH6KXO3P9vb/ecog=";
+    hash = "sha256-s8vu/jfoT2L2zsCW7sKAhdepkJeEHrlsnuPpvsILA2c=";
   };
 
   build-system = [ python3.pkgs.setuptools ];
