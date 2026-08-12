From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] docbook-xml: enable structuredAttrs
Date: Wed, 12 Aug 2026 18:04:43 +0000
Message-ID: <551970.patch.aaf5072f93e1@nixpkgs.nixlore.dev>
In-Reply-To: <551970@nixpkgs.nixlore.dev>
References: <551970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551970/commits/aaf5072f93e19022dbf1f0c723a6412d8b12ce22
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
index f6ff27bc18c1..15c33f4b6056 100644
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     branch = version;
     platforms = lib.platforms.unix;
