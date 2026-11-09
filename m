From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iptools: fix license
Date: Mon, 09 Nov 2026 10:07:16 +0000
Message-ID: <585365.patch.4fe96d18d48d@nixpkgs.nixlore.dev>
In-Reply-To: <585365@nixpkgs.nixlore.dev>
References: <585365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585365/commits/4fe96d18d48d8a2327806ed881e3b81a4c0ec051
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/iptools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iptools/default.nix b/pkgs/development/python-modules/iptools/default.nix
index a93620615b66..dc7d5e66f8f7 100644
--- a/pkgs/development/python-modules/iptools/default.nix
+++ b/pkgs/development/python-modules/iptools/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
   meta = {
     description = "Utilities for manipulating IP addresses including a class that can be used to include CIDR network blocks in Django's INTERNAL_IPS setting";
     homepage = "https://github.com/bd808/python-iptools";
-    license = lib.licenses.bsd0;
+    license = lib.licenses.bsd2;
   };
 }
