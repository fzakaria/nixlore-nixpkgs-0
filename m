From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perl5Packages.XSParseKeyword: actually update src
Date: Tue, 24 Nov 2026 01:11:31 +0000
Message-ID: <592370.patch.f08169306679@nixpkgs.nixlore.dev>
In-Reply-To: <592370@nixpkgs.nixlore.dev>
References: <592370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592370/commits/f0816930667973d47e337c21b76a3ed8f785059c
X-GitHub-Login: nixpkgs-ci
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
index 64e17c0f501f..dfeecb8a9be6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39456,8 +39456,8 @@ with self;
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
