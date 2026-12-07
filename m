From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xscreensaver: enable strictDeps, structuredAttrs
Date: Mon, 07 Dec 2026 13:24:14 +0000
Message-ID: <598765.patch.629fba0e089a@nixpkgs.nixlore.dev>
In-Reply-To: <598765@nixpkgs.nixlore.dev>
References: <598765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598765/commits/629fba0e089a58a162cfdeffc79c34fb45856b7c
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xscreensaver/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index 52101fd46dce..b973367701d8 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xscreensaver";
   version = "6.15";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://www.jwz.org/xscreensaver/xscreensaver-${finalAttrs.version}.tar.gz";
     hash = "sha256-0uaH5WJj+/2Pyh+5zHyTMf1PCWq1fT90glZf4BLDYtM=";
