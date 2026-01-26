From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook_sgml_dtd_{31,41}: set pname and version instead of name
Date: Mon, 26 Jan 2026 22:56:14 +0000
Message-ID: <484201.patch.a9e4e2bc5271@nixpkgs.nixlore.dev>
In-Reply-To: <484201@nixpkgs.nixlore.dev>
References: <484201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484201/commits/a9e4e2bc5271605adda8d8dabbceecaa065eb23f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix | 3 ++-
 pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix
index 0c89451871a4..b90123017bde 100644
--- a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix
+++ b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/3.1.nix
@@ -20,7 +20,8 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "docbook-sgml-3.1";
+  pname = "docbook-sgml";
+  version = "3.1";
 
   dontUnpack = true;
 
diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
index d20313d7e237..b417674798b2 100644
--- a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
+++ b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.1.nix
@@ -20,7 +20,8 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "docbook-sgml-4.1";
+  pname = "docbook-sgml";
+  version = "4.1";
 
   dontUnpack = true;
 
