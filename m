From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] docbook-xsl-*: enable strictDeps
Date: Mon, 10 Aug 2026 12:11:26 +0000
Message-ID: <551108.patch.87d09e88d074@nixpkgs.nixlore.dev>
In-Reply-To: <551108@nixpkgs.nixlore.dev>
References: <551108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551108/commits/87d09e88d074a9af44e018737acf0f082f0292ad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
index a8598e304410..b8bfe26f8179 100644
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
@@ -61,6 +61,8 @@ let
 
         propagatedBuildInputs = [ findXMLCatalogs ];
 
+        strictDeps = true;
+
         dontBuild = true;
 
         installPhase = ''
