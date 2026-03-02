From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] perlPackages.NetAsyncHTTPServer: 0.14 -> 0.15
Date: Mon, 02 Mar 2026 09:02:03 +0000
Message-ID: <495754.patch.774b45dc72b9@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/774b45dc72b9ba1ba20405cf1cb38407ad8b2e89
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9d355b9f542c..7042a93e7af8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25596,15 +25596,16 @@ with self;
 
   NetAsyncHTTPServer = buildPerlModule {
     pname = "Net-Async-HTTP-Server";
-    version = "0.14";
+    version = "0.15";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/Net-Async-HTTP-Server-0.14.tar.gz";
-      hash = "sha256-6nG3kcEtD6X3JubMA/Zuo20bRhNxj2xb84EzvRinsrY=";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/Net-Async-HTTP-Server-0.15.tar.gz";
+      hash = "sha256-Q/HvE+6uETImZXg3KDfE5L37BVax9LRdf12X1M6f6Zo=";
     };
     buildInputs = [
-      Test2Suite
+      HTTPMessage
+      IOAsync
+      ModuleBuild
       TestMetricsAny
-      TestRefcount
     ];
     propagatedBuildInputs = [
       HTTPMessage
