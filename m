From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.badldap: 0.5.10 -> 0.7.1-unstable-2025-10-28
Date: Sun, 02 Nov 2025 20:56:56 +0000
Message-ID: <457902.patch.ac88b6a3bec1@nixpkgs.nixlore.dev>
In-Reply-To: <457902@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902/commits/ac88b6a3bec11eac627bd9dd978a1bbce9d1fde2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/badldap/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/badldap/default.nix b/pkgs/development/python-modules/badldap/default.nix
index 4010e0d781fd..290c57b6e9e1 100644
--- a/pkgs/development/python-modules/badldap/default.nix
+++ b/pkgs/development/python-modules/badldap/default.nix
@@ -15,20 +15,21 @@
   tabulate,
   tqdm,
   unicrypto,
+  unidns,
   wcwidth,
   winacl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "badldap";
-  version = "0.5.10";
+  version = "0.7.1-unstable-2025-10-28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CravateRouge";
     repo = "badldap";
-    tag = version;
-    hash = "sha256-CnHXEE1tdIXv+Qb3pS+cNxVtcTOVaq6mrQxu3wr1Xxo=";
+    rev = "65af61fd7daf7dc7bef9c6248553398e6f604d43"; # no tag available
+    hash = "sha256-14mV+EBrpoR9suPmOYdt2ro1Gcrpj3tuVx/meaVKC2c=";
   };
 
   build-system = [ setuptools ];
@@ -42,6 +43,7 @@ buildPythonPackage rec {
     tabulate
     tqdm
     unicrypto
+    unidns
     wcwidth
     winacl
   ];
