From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.CGI: 4.72 -> 5.02
Date: Mon, 16 Nov 2026 10:33:35 +0000
Message-ID: <588958.patch.530e332d4128@nixpkgs.nixlore.dev>
In-Reply-To: <588958@nixpkgs.nixlore.dev>
References: <588958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588958/commits/530e332d412805e6dfc09e2c21a46dc060961561
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/leejo/CGI.pm/releases/tag/v5.01 points to
https://github.com/leejo/CGI.pm/pull/279

> Most changes only affect malicious or malformed requests. Review the
following before upgrading; full details are in the Changes file. [...]

https://github.com/leejo/CGI.pm/releases/tag/v5.02
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 58fce73ff0f9..607860c917d8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4509,10 +4509,10 @@ with self;
 
   CGI = buildPerlPackage {
     pname = "CGI";
-    version = "4.72";
+    version = "5.02";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/L/LE/LEEJO/CGI-4.72.tar.gz";
-      hash = "sha256-urwcpy2xiAg6HDgS3r6IxEc7lDsffGYigc1XxYCovdk=";
+      url = "mirror://cpan/authors/id/L/LE/LEEJO/CGI-5.02.tar.gz";
+      hash = "sha256-R2N60EE8Un4A4SSdFNugwjQHOtS+8JdG+v1z3YXe1mU=";
     };
     buildInputs = [
       TestDeep
