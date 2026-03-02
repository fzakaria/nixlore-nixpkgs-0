From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] perlPackages.ModuleRuntime: 0.016 -> 0.018
Date: Mon, 02 Mar 2026 09:01:40 +0000
Message-ID: <495754.patch.1e7291e86f45@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/1e7291e86f454f0bea60f33f49209d70cec0aeb3
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 63b6d370a1ae..30f7644def82 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22807,12 +22807,12 @@ with self;
     };
   };
 
-  ModuleRuntime = buildPerlModule {
+  ModuleRuntime = buildPerlPackage {
     pname = "Module-Runtime";
-    version = "0.016";
+    version = "0.018";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Z/ZE/ZEFRAM/Module-Runtime-0.016.tar.gz";
-      hash = "sha256-aDAuxkaDNUfUEL4o4JZ223UAb0qlihHzvbRP/pnw8CQ=";
+      url = "mirror://cpan/authors/id/H/HA/HAARG/Module-Runtime-0.018.tar.gz";
+      hash = "sha256-C/d+9o5TchkU/1VOraIJc1ljELTizxQB/JWGAYB95Xc=";
     };
     meta = {
       description = "Runtime module handling";
