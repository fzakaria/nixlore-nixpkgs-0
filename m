From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.SQLAbstract: 2.000001 -> 2.000003 (#584894)
Date: Mon, 07 Dec 2026 18:08:30 +0000
Message-ID: <598859.patch.3a6f6ebc0a39@nixpkgs.nixlore.dev>
In-Reply-To: <598859@nixpkgs.nixlore.dev>
References: <598859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598859/commits/3a6f6ebc0a392387eef0ce5eca739fde2d5a7724
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 585706ed62b4..cf4a035a8c1a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -31505,10 +31505,10 @@ with self;
 
   SQLAbstract = buildPerlPackage {
     pname = "SQL-Abstract";
-    version = "2.000001";
+    version = "2.000003";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MS/MSTROUT/SQL-Abstract-2.000001.tar.gz";
-      hash = "sha256-NaZCZiw0lCDUS+bg732HZep0PrEq0UOZqjojK7lObpo=";
+      url = "mirror://cpan/authors/id/G/GE/GETTY/SQL-Abstract-2.000003.tar.gz";
+      hash = "sha256-KXE8sZlJtCDBJmoRYwqZYVUs1QlD6q/wTIt6ykQklZI=";
     };
     buildInputs = [
       DataDumperConcise
