From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ci/OWNERS: reduce firefox package ownership
Date: Sat, 26 Jul 2025 14:08:23 +0000
Message-ID: <428609.patch.7d447ae40266@nixpkgs.nixlore.dev>
In-Reply-To: <428609@nixpkgs.nixlore.dev>
References: <428609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428609/commits/7d447ae4026643520e0d6eff0fc28f18c2545e93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces my codeownership to Firefox Rapid, ESR and the update
script. My hope is that will reduce my notification fatigue on Firefox
Beta/Devedition PRs that I needlessly get requested to.

(cherry picked from commit 4a59c529e5529c9d067611facb46a0889eed1d20)
---
 ci/OWNERS | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index f92dd107cadd..51edd50a9181 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -226,7 +226,9 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 
 # Browsers
 /pkgs/build-support/build-mozilla-mach @mweinelt
-/pkgs/applications/networking/browsers/firefox @mweinelt
+/pkgs/applications/networking/browsers/firefox/update.nix
+/pkgs/applications/networking/browsers/firefox/packages/firefox.nix @mweinelt
+/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-*.nix @mweinelt
 /pkgs/applications/networking/browsers/chromium @emilylange @networkException
 /nixos/tests/chromium.nix @emilylange @networkException
 
