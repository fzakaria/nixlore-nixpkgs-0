From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] perlPackages.HTMLTagset: 3.20 -> 3.24
Date: Mon, 02 Mar 2026 09:00:31 +0000
Message-ID: <495754.patch.70031839328a@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/70031839328a0201cc80b3c30db75998205ca1e4
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9ed5fe5a9aba..b10b82510170 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16676,10 +16676,10 @@ with self;
 
   HTMLTagset = buildPerlPackage {
     pname = "HTML-Tagset";
-    version = "3.20";
+    version = "3.24";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PETDANCE/HTML-Tagset-3.20.tar.gz";
-      hash = "sha256-rbF9rJ42zQEfUkOIHJc5QX/RAvznYPjeTpvkxxMRCOI=";
+      url = "mirror://cpan/authors/id/P/PE/PETDANCE/HTML-Tagset-3.24.tar.gz";
+      hash = "sha256-64nhRaYI7R+PFBpXRy7l9p5nWSpDLc0uix27RF8rIws=";
     };
     meta = {
       description = "Data tables useful in parsing HTML";
