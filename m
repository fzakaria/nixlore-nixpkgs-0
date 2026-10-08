From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lxml: enable structuredAttrs
Date: Thu, 08 Oct 2026 16:10:47 +0000
Message-ID: <571783.patch.b53f569dd655@nixpkgs.nixlore.dev>
In-Reply-To: <571783@nixpkgs.nixlore.dev>
References: <571783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571783/commits/b53f569dd655abf620d4457ea0472a280559435b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxml/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix
index 997fe6504a78..c269752e56a8 100644
--- a/pkgs/development/python-modules/lxml/default.nix
+++ b/pkgs/development/python-modules/lxml/default.nix
@@ -57,6 +57,8 @@ buildPythonPackage (finalAttrs: {
     "lxml.etree"
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/lxml/lxml/blob/${finalAttrs.src.tag}/CHANGES.txt";
     description = "Pythonic binding for the libxml2 and libxslt libraries";
