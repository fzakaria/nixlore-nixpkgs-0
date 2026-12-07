From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.EmailAddressXS: 1.05 -> 1.06 (#596260)
Date: Mon, 07 Dec 2026 16:36:27 +0000
Message-ID: <598818.patch.ac2bf15b4ab9@nixpkgs.nixlore.dev>
In-Reply-To: <598818@nixpkgs.nixlore.dev>
References: <598818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598818/commits/ac2bf15b4ab97dc850e398a57245aed6561c001c
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 276f518ff2fc..b25662948e87 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12042,10 +12042,10 @@ with self;
 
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
