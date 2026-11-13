From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shibboleth-sp: 3.0.4.1 -> 3.6.0
Date: Fri, 13 Nov 2026 11:21:00 +0000
Message-ID: <587615.patch.d100863ec2fe@nixpkgs.nixlore.dev>
In-Reply-To: <587615@nixpkgs.nixlore.dev>
References: <587615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587615/commits/d100863ec2fe70f92f514e29e7abd9819288355c
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shibboleth-sp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shibboleth-sp/package.nix b/pkgs/by-name/sh/shibboleth-sp/package.nix
index 3de29985c7f6..d48af617c37f 100644
--- a/pkgs/by-name/sh/shibboleth-sp/package.nix
+++ b/pkgs/by-name/sh/shibboleth-sp/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shibboleth-sp";
-  version = "3.0.4.1";
+  version = "3.6.0";
 
   src = fetchFromCodeberg {
     owner = "Shibboleth";
     repo = "cpp-sp";
     tag = finalAttrs.version;
-    hash = "sha256-ub3TFKbRJKyiNy5+t5Aaiwt29ibOuBx4WiDMV/5qZOE=";
+    hash = "sha256-edcRzf95NILkQbIf6cXNefQuksDHmbqa2jR6QNn/tno=";
   };
 
   # Upgrade to Clang 19 (and thereby LLVM19) causes `std::char_traits` to now be present,
