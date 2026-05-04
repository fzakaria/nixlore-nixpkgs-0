From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pbkdf2: set license
Date: Mon, 04 May 2026 11:35:18 +0000
Message-ID: <516472.patch.aa51c252768e@nixpkgs.nixlore.dev>
In-Reply-To: <516472@nixpkgs.nixlore.dev>
References: <516472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516472/commits/aa51c252768ea11b33211dd67a9e5a958ce54106
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/dlitz/python-pbkdf2
---
 pkgs/development/python-modules/pbkdf2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pbkdf2/default.nix b/pkgs/development/python-modules/pbkdf2/default.nix
index d663be3337cd..f08ecedebfaf 100644
--- a/pkgs/development/python-modules/pbkdf2/default.nix
+++ b/pkgs/development/python-modules/pbkdf2/default.nix
@@ -19,5 +19,6 @@ buildPythonPackage rec {
 
   meta = {
     maintainers = [ ];
+    license = lib.licenses.mit;
   };
 }
