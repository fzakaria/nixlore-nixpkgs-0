From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kdePackages: add donationPage
Date: Wed, 27 May 2026 07:23:18 +0000
Message-ID: <524711.patch.142d500318f8@nixpkgs.nixlore.dev>
In-Reply-To: <524711@nixpkgs.nixlore.dev>
References: <524711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524711/commits/142d500318f8722fcad0243ee5a86495ec2bc8f1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good software deserves our money.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/kde/lib/mk-kde-derivation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 8408a31f2633..a43a4548a391 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -189,6 +189,7 @@ let
   meta = {
     description = projectInfo.${pname}.description;
     homepage = "https://invent.kde.org/${projectInfo.${pname}.repo_path}";
+    donationPage = "https://kde.org/donate/";
     license = lib.filter (l: l != null) (map (l: licensesBySpdxId.${l}) licenseInfo.${pname});
     teams = [ lib.teams.qt-kde ];
     # Platforms are currently limited to what upstream tests in CI, but can be extended if there's interest.
