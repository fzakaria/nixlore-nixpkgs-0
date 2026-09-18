From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtk-doc: patch interpreter line for gtkdocize
Date: Fri, 18 Sep 2026 12:16:39 +0000
Message-ID: <564567.patch.a244bf2117b9@nixpkgs.nixlore.dev>
In-Reply-To: <564567@nixpkgs.nixlore.dev>
References: <564567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564567/commits/a244bf2117b993b1de7aca00277e43e147beef49
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk-doc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gt/gtk-doc/package.nix b/pkgs/by-name/gt/gtk-doc/package.nix
index 475149609a7b..67f54759ee1a 100644
--- a/pkgs/by-name/gt/gtk-doc/package.nix
+++ b/pkgs/by-name/gt/gtk-doc/package.nix
@@ -5,6 +5,7 @@
   ninja,
   pkg-config,
   python3,
+  bashNonInteractive,
   docbook_xml_dtd_43,
   docbook-xsl-nons,
   libxslt,
@@ -51,6 +52,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     docbook_xml_dtd_43
     docbook-xsl-nons
     libxslt
