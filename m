From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.runtype: use pname instead of name
Date: Mon, 10 Aug 2026 09:19:25 +0000
Message-ID: <551071.patch.791a71d03ae8@nixpkgs.nixlore.dev>
In-Reply-To: <551071@nixpkgs.nixlore.dev>
References: <551071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551071/commits/791a71d03ae8e64738d6dc7d27d7483746e5b47f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/runtype/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/runtype/default.nix b/pkgs/development/python-modules/runtype/default.nix
index 51299dde3c44..981415ce59f9 100644
--- a/pkgs/development/python-modules/runtype/default.nix
+++ b/pkgs/development/python-modules/runtype/default.nix
@@ -5,7 +5,7 @@
   poetry-core,
 }:
 buildPythonPackage (finalAttrs: {
-  name = "runtype";
+  pname = "runtype";
   version = "0.5.3";
 
   __structuredAttrs = true;
