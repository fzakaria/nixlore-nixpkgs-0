From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] perl5Packages.XSParseKeyword: actually update src
Date: Mon, 09 Nov 2026 16:52:44 +0000
Message-ID: <585575.patch.800fccb59a19@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/800fccb59a19d448c1f59834811033643c652a41
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
