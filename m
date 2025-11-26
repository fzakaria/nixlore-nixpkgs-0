From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] i18next-cli: link to CHANGELOG.md instead of github release page
Date: Wed, 26 Nov 2025 02:58:54 +0000
Message-ID: <465134.patch.c4036e14022f@nixpkgs.nixlore.dev>
In-Reply-To: <465134@nixpkgs.nixlore.dev>
References: <465134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465134/commits/c4036e14022f057e3635ed4a0df28d7b1f01969d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easier to view multiple releases' changelogs this way.

(cherry picked from commit 6fbc1cea0ab3f8d3811eef229433847dc515e3b9)
---
 pkgs/by-name/i1/i18next-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/i1/i18next-cli/package.nix b/pkgs/by-name/i1/i18next-cli/package.nix
index 59452c89ed73..6c13bbff049c 100644
--- a/pkgs/by-name/i1/i18next-cli/package.nix
+++ b/pkgs/by-name/i1/i18next-cli/package.nix
@@ -29,7 +29,7 @@ buildNpmPackage rec {
 
   meta = {
     description = "A unified, high-performance i18next CLI";
-    changelog = "https://github.com/i18next/i18next-cli/releases/tag/v${version}";
+    changelog = "https://github.com/i18next/i18next-cli/blob/v${version}/CHANGELOG.md";
     homepage = "https://www.locize.com/blog/i18next-cli";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.pbek ];
