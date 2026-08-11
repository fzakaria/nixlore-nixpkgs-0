From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docbook-xsl-*: enable strictDeps
Date: Tue, 11 Aug 2026 21:00:39 +0000
Message-ID: <551621.patch.9bd135b2c3a8@nixpkgs.nixlore.dev>
In-Reply-To: <551621@nixpkgs.nixlore.dev>
References: <551621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551621/commits/9bd135b2c3a8be8298c8b37981453ff8e8d74868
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
