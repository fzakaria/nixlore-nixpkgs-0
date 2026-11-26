From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pybraendstofpriser: remove stale comment
Date: Thu, 26 Nov 2026 14:38:12 +0000
Message-ID: <593661.patch.b6fe83ad1e7f@nixpkgs.nixlore.dev>
In-Reply-To: <593661@nixpkgs.nixlore.dev>
References: <593661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593661/commits/b6fe83ad1e7fe8e54c5f986f97a948da452b8ac2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed comments regarding license clarification.
---
 pkgs/development/python-modules/pybraendstofpriser/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybraendstofpriser/default.nix b/pkgs/development/python-modules/pybraendstofpriser/default.nix
index a32085011e55..aabb54e94eef 100644
--- a/pkgs/development/python-modules/pybraendstofpriser/default.nix
+++ b/pkgs/development/python-modules/pybraendstofpriser/default.nix
@@ -34,8 +34,6 @@ buildPythonPackage (finalAttrs: {
     description = "Library for fetching fuel prices from Fuelprices.dk API";
     homepage = "https://github.com/MTrab/pybraendstofpriser";
     changelog = "https://github.com/MTrab/pybraendstofpriser/releases/tag/${finalAttrs.src.tag}";
-    # Awaiting license clarification from upstream.
-    # https://github.com/MTrab/pybraendstofpriser/issues/44
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
