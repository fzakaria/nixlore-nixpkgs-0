From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] perlPackages.MinionBackendmysql: 1.003 -> 1.007
Date: Mon, 02 Mar 2026 09:01:30 +0000
Message-ID: <495754.patch.4816ec866173@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/4816ec866173726a50d56c7d9470d2a7bf9ed2e8
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f87fff93f70f..a1adecd0dbda 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22055,14 +22055,15 @@ with self;
 
   MinionBackendmysql = buildPerlPackage {
     pname = "Minion-Backend-mysql";
-    version = "1.003";
+    version = "1.007";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PR/PREACTION/Minion-Backend-mysql-1.003.tar.gz";
-      hash = "sha256-aaJcJAyw5NTvTxqjKgTt+Nolt+jTqCDP1kVhWZ7aRUI=";
+      url = "mirror://cpan/authors/id/P/PR/PREACTION/Minion-Backend-mysql-1.007.tar.gz";
+      hash = "sha256-8Eh8L/JsQj4b5lqVWp2wQnpR2mcCa0T9LWMijgN21Hw=";
     };
     buildInputs = [ Testmysqld ];
     propagatedBuildInputs = [
       Minion
+      Mojolicious
       Mojomysql
     ];
     meta = {
