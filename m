From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meep: 1.35.0 -> 1.35.1
Date: Thu, 12 Nov 2026 10:31:54 +0000
Message-ID: <587116.patch.b4413477d908@nixpkgs.nixlore.dev>
In-Reply-To: <587116@nixpkgs.nixlore.dev>
References: <587116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587116/commits/b4413477d9086e7eafc7d4b75496688dc244a177
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index fb1ca9f490ed..7f9a79a2d778 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -36,13 +36,13 @@ assert !lapack.isILP64;
 
 buildPythonPackage rec {
   pname = "meep";
-  version = "1.35.0";
+  version = "1.35.1";
 
   src = fetchFromGitHub {
     owner = "NanoComp";
     repo = "meep";
     tag = "v${version}";
-    hash = "sha256-ijgzu4gWH0n3G9P0T9JhYbnyLLf5NCbYgExJIyBTWfk=";
+    hash = "sha256-Eq3yCn778ab3ymgkrbZfgixKUsXYla/CQWFrIiBTGzc=";
   };
 
   pyproject = false;
