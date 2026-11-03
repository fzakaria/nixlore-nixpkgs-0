From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] perlPackages.Mojolicious: 9.48 -> 9.53
Date: Tue, 03 Nov 2026 01:19:20 +0000
Message-ID: <582503.patch.c6dc48ddaba1@nixpkgs.nixlore.dev>
In-Reply-To: <582503@nixpkgs.nixlore.dev>
References: <582503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582503/commits/c6dc48ddaba13f6ad1af55530e9b12bc76c9d7e5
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
index dff5dc3ae8b5..19b5f22826dc 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22975,10 +22975,10 @@ with self;
 
   Mojolicious = buildPerlPackage {
     pname = "Mojolicious";
-    version = "9.48";
+    version = "9.53";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-9.48.tar.gz";
-      hash = "sha256-Jv8EFSgR/VsaNrR9mewhnFiZW6jnsVugKzPQdwpe7pg=";
+      url = "mirror://cpan/authors/id/S/SR/SRI/Mojolicious-9.53.tar.gz";
+      hash = "sha256-ehQX1hg5KeJ0iFyB4QnjozHAWcM84YJJKcHegdn+c78=";
     };
     meta = {
       description = "Real-time web framework";
