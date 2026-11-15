From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python316: fix typo referring to python315 packages
Date: Sun, 15 Nov 2026 02:02:48 +0000
Message-ID: <588435.patch.b7fcde3397d5@nixpkgs.nixlore.dev>
In-Reply-To: <588435@nixpkgs.nixlore.dev>
References: <588435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588435/commits/b7fcde3397d512cca3903d330981c18d971fcce1
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 0583c54f97c5..8ddce68bd172 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -87,7 +87,7 @@
     };
 
     python316 = callPackage ./cpython {
-      self = __splicedPackages.python315;
+      self = __splicedPackages.python316;
       sourceVersion = {
         major = "3";
         minor = "16";
