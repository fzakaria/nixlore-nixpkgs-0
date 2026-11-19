From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.XSParseKeyword: 0.48 -> 0.51
Date: Thu, 19 Nov 2026 11:19:14 +0000
Message-ID: <590390.patch.5550e94d9dfe@nixpkgs.nixlore.dev>
In-Reply-To: <590390@nixpkgs.nixlore.dev>
References: <590390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590390/commits/5550e94d9dfed5c4440d227174ad1d63b30abfc1
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes CVE-2026-85644

Changelog: https://metacpan.org/release/PEVANS/XS-Parse-Keyword-0.51/changes
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6dd44023e24c..e29cb1eb6981 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39571,7 +39571,7 @@ with self;
 
   XSParseKeyword = buildPerlModule {
     pname = "XS-Parse-Keyword";
-    version = "0.48";
+    version = "0.51";
     src = fetchurl {
       url = "mirror://cpan/authors/id/P/PE/PEVANS/XS-Parse-Keyword-0.48.tar.gz";
       hash = "sha256-hXoHC6Rlq1uJ1NjTbZI1jt1m5ee0qRWEYR2FElrJqcc=";
