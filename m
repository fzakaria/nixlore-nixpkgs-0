From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] perlPackages.Plack: 1.0053 -> 1.0057
Date: Wed, 28 Oct 2026 17:55:59 +0000
Message-ID: <580162.patch.f386f0af9052@nixpkgs.nixlore.dev>
In-Reply-To: <580162@nixpkgs.nixlore.dev>
References: <580162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580162/commits/f386f0af9052c7d477f7ef3edfeadc2301e955a1
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-110332, CVE-2026-110333, CVE-2026-110334,
CVE-2026-110335 and CVE-2026-115825.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f73ab412fc1e..7049aa65a28a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -28569,10 +28569,10 @@ with self;
 
   Plack = buildPerlPackage {
     pname = "Plack";
-    version = "1.0053";
+    version = "1.0057";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Plack-1.0053.tar.gz";
-      hash = "sha256-QPxEA0wWTpr3DdCP++5AjCQwLsDbMQ0pAd9xdTuxZ9o=";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Plack-1.0057.tar.gz";
+      hash = "sha256-Ac/gNidnA/Ys9sHOx8fmMEIGd0mN+nvDM62I7KnXp2U=";
     };
     buildInputs = [
       AuthenSimplePasswd
