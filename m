From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] perlPackages.Starlet: 0.32 -> 0.33
Date: Tue, 03 Nov 2026 01:19:15 +0000
Message-ID: <582503.patch.eafafc68cdb6@nixpkgs.nixlore.dev>
In-Reply-To: <582503@nixpkgs.nixlore.dev>
References: <582503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582503/commits/eafafc68cdb689eab289fb315ad1f6e54ab74fba
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-115865, CVE-2026-115866, CVE-2026-116127 and
CVE-2026-116128.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 16eeb0b5e573..aea46c7084e8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -31678,10 +31678,10 @@ with self;
 
   Starlet = buildPerlPackage {
     pname = "Starlet";
-    version = "0.32";
+    version = "0.33";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/K/KA/KAZUHO/Starlet-0.32.tar.gz";
-      hash = "sha256-gZI9OmCX3YHH4Og9SBvuof89ZejgHY0f59yziFV1vY8=";
+      url = "mirror://cpan/authors/id/K/KA/KAZUHO/Starlet-0.33.tar.gz";
+      hash = "sha256-LaabtgipqwhjCjwYm0ZvfzZoEXMnC+F6iefihA1gdPs=";
     };
     buildInputs = [
       LWP
