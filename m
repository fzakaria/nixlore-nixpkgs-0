From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rdflib: 7.5.0 -> 7.6.0
Date: Fri, 13 Feb 2026 12:57:08 +0000
Message-ID: <490106.patch.a27f9b608781@nixpkgs.nixlore.dev>
In-Reply-To: <490106@nixpkgs.nixlore.dev>
References: <490106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490106/commits/a27f9b608781a82fc508abe9b4bd93a02cec6a70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rdflib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rdflib/default.nix b/pkgs/development/python-modules/rdflib/default.nix
index 79b19a0ed0db..0895af463037 100644
--- a/pkgs/development/python-modules/rdflib/default.nix
+++ b/pkgs/development/python-modules/rdflib/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "rdflib";
-  version = "7.5.0";
+  version = "7.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RDFLib";
     repo = "rdflib";
     tag = version;
-    hash = "sha256-jZ5mbTz/ra/ZHAFyMmtqaM4RZw851gfTCBCRuPcGeYA=";
+    hash = "sha256-05p7KSAymRn7KBIyKcgarAeUlMMku/DHfEg4HfZ3Llw=";
   };
 
   build-system = [ poetry-core ];
