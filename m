From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.obfsproxy: set license
Date: Mon, 04 May 2026 11:34:57 +0000
Message-ID: <516471.patch.7f2c301aa8c9@nixpkgs.nixlore.dev>
In-Reply-To: <516471@nixpkgs.nixlore.dev>
References: <516471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516471/commits/7f2c301aa8c96a0d38fd646322a534500c1dba37
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: $src/LICENSE
---
 pkgs/development/python-modules/obfsproxy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/obfsproxy/default.nix b/pkgs/development/python-modules/obfsproxy/default.nix
index 523f625c44a8..3f262cb7ddd2 100644
--- a/pkgs/development/python-modules/obfsproxy/default.nix
+++ b/pkgs/development/python-modules/obfsproxy/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage rec {
     description = "Pluggable transport proxy";
     homepage = "https://www.torproject.org/projects/obfsproxy";
     maintainers = with lib.maintainers; [ thoughtpolice ];
+    license = lib.licenses.bsd3;
   };
 }
