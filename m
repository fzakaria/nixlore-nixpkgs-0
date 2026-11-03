From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] perlPackages.NetIDNEncode: 2.590 -> 2.600
Date: Tue, 03 Nov 2026 01:19:16 +0000
Message-ID: <582503.patch.d284072ae3aa@nixpkgs.nixlore.dev>
In-Reply-To: <582503@nixpkgs.nixlore.dev>
References: <582503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582503/commits/d284072ae3aa47334243bf252801a8fccb288353
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index aea46c7084e8..e8fe69627415 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -25976,10 +25976,10 @@ with self;
 
   NetIDNEncode = buildPerlModule {
     pname = "Net-IDN-Encode";
-    version = "2.590";
+    version = "2.600";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/P/PJ/PJCJ/Net-IDN-Encode-2.590-TRIAL.tar.gz";
-      hash = "sha256-SQgTbv5V4Ov/WlU1ZezZenbao0Yn+ncs7seMjB5yTTs=";
+      url = "mirror://cpan/authors/id/P/PJ/PJCJ/Net-IDN-Encode-2.600.tar.gz";
+      hash = "sha256-EE9WwCXKfJFHQb2GDQ+u6YgkK5+lBDiF/fAk6HDfe/M=";
     };
     buildInputs = [ TestNoWarnings ];
     meta = {
