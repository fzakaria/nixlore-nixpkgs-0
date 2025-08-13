From: "Petingoso" <petingavasco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] perlPackages.Minion: 10.30 -> 10.31
Date: Wed, 13 Aug 2025 20:50:05 +0000
Message-ID: <433491.patch.ff648a98a61b@nixpkgs.nixlore.dev>
In-Reply-To: <433491@nixpkgs.nixlore.dev>
References: <433491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433491/commits/ff648a98a61bcf1a0f03688bff6cec39252eaa07
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c198c0a327d6..ff772f4e8854 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21462,10 +21462,10 @@ with self;
 
   Minion = buildPerlPackage {
     pname = "Minion";
-    version = "10.30";
+    version = "10.31";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Minion-10.30.tar.gz";
-      hash = "sha256-twS9ZuxK8cAzlGifAsCsBIDr0GzpzKFykVAbkgLG7Rw=";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Minion-10.31.tar.gz";
+      hash = "sha256-MGj5kDPmnfCBRbWEqR7iJPTpfcYkLhAiIegiCj8oUDs=";
     };
     propagatedBuildInputs = [
       Mojolicious
