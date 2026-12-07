From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.JSONXS: 4.04 -> 4.06 (#588576)
Date: Mon, 07 Dec 2026 17:45:35 +0000
Message-ID: <598845.patch.57604f2adb35@nixpkgs.nixlore.dev>
In-Reply-To: <598845@nixpkgs.nixlore.dev>
References: <598845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598845/commits/57604f2adb352cae78c21e6ffc643020c76968b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 253163fb93a416e75bd996a77546b8e70c46f397)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e94ade74b9da..3a111a5ec657 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18743,10 +18743,10 @@ with self;
 
   JSONXS = buildPerlPackage {
     pname = "JSON-XS";
-    version = "4.04";
+    version = "4.06";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/JSON-XS-4.04.tar.gz";
-      hash = "sha256-jv8enzBMViW1mre0IlhBX20+NoHB3atrclUYoBin9eA=";
+      url = "mirror://cpan/authors/id/M/ML/MLEHMANN/JSON-XS-4.06.tar.gz";
+      hash = "sha256-B/CbNp9kV1yyaafWVy+yU/50fej6sd2cG6RuWuGc0qA=";
     };
     propagatedBuildInputs = [ TypesSerialiser ];
     buildInputs = [ CanaryStability ];
