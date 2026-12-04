From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] perlPackages.XSParseKeyword: 0.48 -> 0.51
Date: Fri, 04 Dec 2026 11:45:09 +0000
Message-ID: <597473.patch.3ec4c485542e@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/3ec4c485542ec76b6c52295258a1b6870c20271c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114509.TG6WqtZgP7wt7gKbdjd62F5tV2tWVaguBT1Afe468Uo@z>

fixes CVE-2026-85644

Changelog: https://metacpan.org/release/PEVANS/XS-Parse-Keyword-0.51/changes
(cherry picked from commit 5550e94d9dfed5c4440d227174ad1d63b30abfc1)
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 21915be91e8d..35df1c6501be 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39673,7 +39673,7 @@ with self;
 
   XSParseKeyword = buildPerlModule {
     pname = "XS-Parse-Keyword";
-    version = "0.48";
+    version = "0.51";
     src = fetchurl {
       url = "mirror://cpan/authors/id/P/PE/PEVANS/XS-Parse-Keyword-0.48.tar.gz";
       hash = "sha256-hXoHC6Rlq1uJ1NjTbZI1jt1m5ee0qRWEYR2FElrJqcc=";
