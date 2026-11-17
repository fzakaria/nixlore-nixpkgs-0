From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] perlPackages.MIMETools: 5.509 -> 5.522
Date: Tue, 17 Nov 2026 12:01:59 +0000
Message-ID: <589485.patch.db6460d08876@nixpkgs.nixlore.dev>
In-Reply-To: <589485@nixpkgs.nixlore.dev>
References: <589485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589485/commits/db6460d08876106ba3c2745b34e264048260ee4f
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-116264, CVE-2026-116265, CVE-2026-116266,
CVE-2026-116267, CVE-2026-116268, CVE-2026-116269, CVE-2026-116270,
CVE-2026-116271, CVE-2026-116272 and CVE-2026-116273.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
(cherry picked from commit 36c8c4f993b8fdaee599383beb45a93c51165860)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f98759b6bb44..45f7a63df6e0 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -21874,10 +21874,10 @@ with self;
 
   MIMETools = buildPerlPackage {
     pname = "MIME-tools";
-    version = "5.509";
+    version = "5.522";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/D/DS/DSKOLL/MIME-tools-5.509.tar.gz";
-      hash = "sha256-ZFefDJI9gdmiGUWG5Hw0dVGeJkbktcECqJIHWfrPaXM=";
+      url = "mirror://cpan/authors/id/D/DS/DSKOLL/MIME-tools-5.522.tar.gz";
+      hash = "sha256-zQe1PUgdGYaWwCxi8DS8EEaOqxV0QFFd4AJegLD0kz8=";
     };
     propagatedBuildInputs = [ MailTools ];
     buildInputs = [ TestDeep ];
