From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.XSParseKeyword: actually update src
Date: Tue, 24 Nov 2026 02:54:43 +0000
Message-ID: <592393.patch.501500d90d4c@nixpkgs.nixlore.dev>
In-Reply-To: <592393@nixpkgs.nixlore.dev>
References: <592393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592393/commits/501500d90d4c085c6ce8199ebdaa06670bd30805
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5550e94d9dfed5c4440d227174ad1d63b30abfc1 didn't actually update the
src. we tested it locally correctly, but and skimmed the pr diff to make
sure there was nothing odd, completely missing it didn't actually do
what it said on the tin.
---
 pkgs/top-level/perl-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e29cb1eb6981..e79feee868bf 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39573,8 +39573,8 @@ with self;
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
