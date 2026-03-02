From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] perlPackages.NetAsyncHTTP: 0.49 -> 0.50
Date: Mon, 02 Mar 2026 09:02:02 +0000
Message-ID: <495754.patch.80ae27dcee77@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/80ae27dcee77b1a1a4109a3535578d1d32e4dcdf
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 18a7b1af2af7..9d355b9f542c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25560,17 +25560,19 @@ with self;
 
   NetAsyncHTTP = buildPerlModule {
     pname = "Net-Async-HTTP";
-    version = "0.49";
+    version = "0.50";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/Net-Async-HTTP-0.49.tar.gz";
-      hash = "sha256-OSBtBpSV0bhq7jeqitPJM0025ZzObPec04asDPN5jNs=";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/Net-Async-HTTP-0.50.tar.gz";
+      hash = "sha256-koRbj/3S3IHey+inuZID5ONJcd5mJKy1wQqp/weIW4c=";
     };
     buildInputs = [
       HTTPCookies
-      Test2Suite
+      IOAsync
+      ModuleBuild
       TestMetricsAny
     ];
     propagatedBuildInputs = [
+      ApacheTest
       Future
       HTTPMessage
       IOAsync
