From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.9.11 -> 0.4.9.12
Date: Wed, 09 Sep 2026 10:18:23 +0000
Message-ID: <561554.patch.5fcbf1414260@nixpkgs.nixlore.dev>
In-Reply-To: <561554@nixpkgs.nixlore.dev>
References: <561554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561554/commits/5fcbf1414260663f0e05e285ba5dd3e509952383
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://gitlab.torproject.org/tpo/core/tor/-/raw/tor-0.4.9.12/ReleaseNotes
diff: https://gitlab.torproject.org/tpo/core/tor/-/compare/tor-0.4.9.11...tor-0.4.9.12
trove: https://gitlab.torproject.org/tpo/core/team/-/wikis/NetworkTeam/TROVE

as per TROVE identifiers, this fixes eight high severity security issues.

Fixes: TROVE-2026-032, TROVE-2026-033, TROVE-2026-034, TROVE-2026-035,
TROVE-2026-036, TROVE-2026-040, TROVE-2026-042, TROVE-2026-043

(cherry picked from commit fa2c5a40ebd821aac7526116ab884b36f4761920)
---
 pkgs/by-name/to/tor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 02543dacc7e4..f7f8824a4b0c 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -46,11 +46,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tor";
-  version = "0.4.9.11";
+  version = "0.4.9.12";
 
   src = fetchurl {
     url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
-    hash = "sha256-LmwXIBGMgSrPAHn9R8+Rtr+rpddmwyHE09KijWoRqO0=";
+    hash = "sha256-wNMHydza7khIqMpT6dbE7JKCPk8wvhJ5Cw+938ZRX1s=";
   };
 
   outputs = [
