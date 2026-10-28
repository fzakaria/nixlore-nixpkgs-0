From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] perlPackages.podlators: 5.01 -> 6.1.1
Date: Wed, 28 Oct 2026 17:55:57 +0000
Message-ID: <580162.patch.5ee2b3352071@nixpkgs.nixlore.dev>
In-Reply-To: <580162@nixpkgs.nixlore.dev>
References: <580162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580162/commits/5ee2b335207139e460b7ab6dffa4ad0ebe97c8e4
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-82560.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e2586cd8b474..e8a16fea0c56 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -29846,10 +29846,10 @@ with self;
 
   podlators = buildPerlPackage {
     pname = "podlators";
-    version = "5.01";
+    version = "6.1.1";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RR/RRA/podlators-5.01.tar.gz";
-      hash = "sha256-zP0d+fGkfwlbzm1xj61a9A94ziSR8scjlibhW3AgvHE=";
+      url = "mirror://cpan/authors/id/R/RR/RRA/podlators-v6.1.1.tar.gz";
+      hash = "sha256-cJp9xKIlloPrL4nghexwz3Q3ENlQUQ5Insbdyj64DGg=";
     };
     preCheck = ''
       # remove failing spdx check
