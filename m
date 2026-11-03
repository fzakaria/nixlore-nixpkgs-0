From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] perlPackages.libnet: 3.15 -> 3.16
Date: Tue, 03 Nov 2026 01:19:17 +0000
Message-ID: <582503.patch.1a80aaf9c8b9@nixpkgs.nixlore.dev>
In-Reply-To: <582503@nixpkgs.nixlore.dev>
References: <582503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582503/commits/1a80aaf9c8b90f0b575b12fb1208135a761b3916
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-93469.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Stig Palmquist <git@stig.io>
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e8fe69627415..1cebe072fa21 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19022,10 +19022,10 @@ with self;
 
   libnet = buildPerlPackage {
     pname = "libnet";
-    version = "3.15";
+    version = "3.16";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SH/SHAY/libnet-3.15.tar.gz";
-      hash = "sha256-px9NtYDhp2fWk2+qW6848fpheCQ0LaB4tWEoPob49KI=";
+      url = "mirror://cpan/authors/id/S/SH/SHAY/libnet-3.16.tar.gz";
+      hash = "sha256-QUcrAEfLoCwgPT0CudTPcrQTRpl7JsebRZvmFZsMCHU=";
     };
     meta = {
       description = "Collection of network protocol modules";
