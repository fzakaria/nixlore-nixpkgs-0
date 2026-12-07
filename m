From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.EmailAddressXS: 1.05 -> 1.06 (#596260)
Date: Mon, 07 Dec 2026 17:48:16 +0000
Message-ID: <598846.patch.efb2821a506e@nixpkgs.nixlore.dev>
In-Reply-To: <598846@nixpkgs.nixlore.dev>
References: <598846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598846/commits/efb2821a506e32cad2c0852abcf9ef5958374688
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit ac2bf15b4ab97dc850e398a57245aed6561c001c)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d50aa0d6967c..cf5e5fe2a5e9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11855,10 +11855,10 @@ with self;
 
   EmailAddressXS = buildPerlPackage {
     pname = "Email-Address-XS";
-    version = "1.05";
+    version = "1.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PA/PALI/Email-Address-XS-1.05.tar.gz";
-      hash = "sha256-FRC38Q1nIBA3zVDSLJ1rJu7KVe3tpM20a7yiflmk6hY=";
+      url = "mirror://cpan/authors/id/P/PA/PALI/Email-Address-XS-1.06.tar.gz";
+      hash = "sha256-2N4U+lIrt0Z3gmFhFCZHgYdoMtvwR9448uAk7i45ar4=";
     };
     meta = {
       description = "Parse and format RFC 5322 email addresses and groups";
