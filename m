From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] perlPackages.Starman: 0.4018 -> 0.4019
Date: Tue, 17 Nov 2026 12:02:02 +0000
Message-ID: <589485.patch.1ba2e140c4cc@nixpkgs.nixlore.dev>
In-Reply-To: <589485@nixpkgs.nixlore.dev>
References: <589485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589485/commits/1ba2e140c4ccf5de9fa6a360a0a401db7c1edce9
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-115817, CVE-2026-115822, CVE-2026-115823 and
CVE-2026-115824.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
(cherry picked from commit 2f383fb19a5b9fc0d60d4619711c44b2c0aaa4e0)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 38c39e7c54de..5f1bae26365e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -31612,10 +31612,10 @@ with self;
 
   Starman = buildPerlModule {
     pname = "Starman";
-    version = "0.4018";
+    version = "0.4019";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Starman-0.4018.tar.gz";
-      hash = "sha256-bY2yl9hRFB+k/3dI3/BVG+K6j5pELtnKrGRNvMmjbt0=";
+      url = "mirror://cpan/authors/id/M/MI/MIYAGAWA/Starman-0.4019.tar.gz";
+      hash = "sha256-SjPyCmoyUJOPyF4hd540xW4VaJX+So+oyDrE6W7K72E=";
     };
     buildInputs = [
       LWP
