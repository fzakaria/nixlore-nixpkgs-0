From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapdedup: 1.3 -> 1.5
Date: Thu, 03 Sep 2026 04:46:55 +0000
Message-ID: <559375.patch.b53646034bfb@nixpkgs.nixlore.dev>
In-Reply-To: <559375@nixpkgs.nixlore.dev>
References: <559375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559375/commits/b53646034bfb064bed85c58c1f0e5fd78e892011
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapdedup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imapdedup/package.nix b/pkgs/by-name/im/imapdedup/package.nix
index 9ba9367dbab2..013e4b8564c3 100644
--- a/pkgs/by-name/im/imapdedup/package.nix
+++ b/pkgs/by-name/im/imapdedup/package.nix
@@ -5,7 +5,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "imapdedup";
-  version = "1.3";
+  version = "1.5";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "quentinsf";
     repo = "IMAPdedup";
     tag = finalAttrs.version;
-    hash = "sha256-NcIfTjswQmt8CW4tzBRo/8MaxAbrnifsQxqbZyNIbzg=";
+    hash = "sha256-YpnBMyNPQ9ciJJCk+fK6+k7h330xWtEW3PzyydDYmPA=";
   };
 
   build-system = with python3Packages; [ hatchling ];
