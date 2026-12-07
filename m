From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.SQLAbstract: 2.000001 -> 2.000003 (#584894)
Date: Mon, 07 Dec 2026 18:44:56 +0000
Message-ID: <598882.patch.d29987c3ffc4@nixpkgs.nixlore.dev>
In-Reply-To: <598882@nixpkgs.nixlore.dev>
References: <598882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598882/commits/d29987c3ffc4cd67938b1c03e19dc1ff77d91443
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 3a6f6ebc0a392387eef0ce5eca739fde2d5a7724)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e94ade74b9da..92293956c0c2 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -31455,10 +31455,10 @@ with self;
 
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
