From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] perl5Packages.XSParseKeyword: actually update src
Date: Fri, 04 Dec 2026 11:45:11 +0000
Message-ID: <597473.patch.800fccb59a19@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/800fccb59a19d448c1f59834811033643c652a41
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114511.5XdR0SESNVg6GMSSyNQu_b1JKwOlNttFJYZyxmFK2PA@z>

5550e94d9dfed5c4440d227174ad1d63b30abfc1 didn't actually update the
src. we tested it locally correctly, but and skimmed the pr diff to make
sure there was nothing odd, completely missing it didn't actually do
what it said on the tin.

(cherry picked from commit 501500d90d4c085c6ce8199ebdaa06670bd30805)
---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 35df1c6501be..a93370cdc00f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39675,8 +39675,8 @@ with self;
     pname = "XS-Parse-Keyword";
     version = "0.51";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PE/PEVANS/XS-Parse-Keyword-0.48.tar.gz";
-      hash = "sha256-hXoHC6Rlq1uJ1NjTbZI1jt1m5ee0qRWEYR2FElrJqcc=";
+      url = "mirror://cpan/authors/id/P/PE/PEVANS/XS-Parse-Keyword-0.51.tar.gz";
+      hash = "sha256-nc/fTKNXyqZVfAS/biFcHvR4TVcRqyRsVAC0mGOj9hs=";
     };
     buildInputs = [
       ExtUtilsCChecker
