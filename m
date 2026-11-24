From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.XSParseKeyword: 0.48 -> 0.51
Date: Tue, 24 Nov 2026 01:11:30 +0000
Message-ID: <592370.patch.e0bdd1cb0012@nixpkgs.nixlore.dev>
In-Reply-To: <592370@nixpkgs.nixlore.dev>
References: <592370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592370/commits/e0bdd1cb0012ae5c3fc797a3004d9003623f3eab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes CVE-2026-85644

Changelog: https://metacpan.org/release/PEVANS/XS-Parse-Keyword-0.51/changes
(cherry picked from commit 5550e94d9dfed5c4440d227174ad1d63b30abfc1)
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index fdc45de75749..64e17c0f501f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39454,7 +39454,7 @@ with self;
 
   XSParseKeyword = buildPerlModule {
     pname = "XS-Parse-Keyword";
-    version = "0.48";
+    version = "0.51";
     src = fetchurl {
       url = "mirror://cpan/authors/id/P/PE/PEVANS/XS-Parse-Keyword-0.48.tar.gz";
       hash = "sha256-hXoHC6Rlq1uJ1NjTbZI1jt1m5ee0qRWEYR2FElrJqcc=";
