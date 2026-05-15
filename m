From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.opensfm: add geospatial team
Date: Fri, 15 May 2026 10:48:09 +0000
Message-ID: <520390.patch.285d04c859af@nixpkgs.nixlore.dev>
In-Reply-To: <520390@nixpkgs.nixlore.dev>
References: <520390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520390/commits/285d04c859afbbac1cf9666adc4f9c7f36d1d7ff
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensfm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index 2a7a13e7924c..8be40ab1731a 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -173,6 +173,7 @@ buildPythonPackage (finalAttrs: {
       lib.maintainers.pbsds
       lib.maintainers.SomeoneSerge
     ];
+    teams = [ lib.teams.geospatial ];
     license = lib.licenses.bsd2;
     changelog = "https://github.com/mapillary/OpenSfM/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     description = "Open source Structure-from-Motion pipeline from Mapillary";
