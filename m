From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] ci/OWNERS: update firefox paths for by-name migration
Date: Sat, 04 Jul 2026 23:45:01 +0000
Message-ID: <538533.patch.a0cdff5ecb58@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/a0cdff5ecb58f5baac31a94be674ee647d97e3c2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the paths for the firefox family of packages to reflect their
new locations under the RFC 140 pkgs/by-name directory structure.
Replaces individual file targets with a wildcard directory match to
satisfy the codeowners-validator CI check.

Assisted-by: Gemini 3.1 Pro
---
 ci/OWNERS | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index e2153236ced0..982498ff455e 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -238,9 +238,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 
 # Browsers
 /pkgs/build-support/build-mozilla-mach @mweinelt
-/pkgs/applications/networking/browsers/firefox/update.nix
-/pkgs/applications/networking/browsers/firefox/packages/firefox.nix @mweinelt
-/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-*.nix @mweinelt
+/pkgs/by-name/fi/firefox*/ @mweinelt
 /pkgs/applications/networking/browsers/chromium @emilylange @networkException
 /nixos/tests/chromium.nix @emilylange @networkException
 
