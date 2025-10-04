From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] cscope: switch to bsd3 license
Date: Sat, 04 Oct 2025 14:58:02 +0000
Message-ID: <448555.patch.576b4f8a0e6b@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/576b4f8a0e6bdfa9d725bcdb94ead8b687a33fa3
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/cscope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/cscope/package.nix b/pkgs/by-name/cs/cscope/package.nix
index 6e836948008c..9982c1787732 100644
--- a/pkgs/by-name/cs/cscope/package.nix
+++ b/pkgs/by-name/cs/cscope/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
       used to manage projects involving 20 million lines of code!
     '';
 
-    license = "BSD-style";
+    license = lib.licenses.bsd3;
 
     homepage = "https://cscope.sourceforge.net/";
 
