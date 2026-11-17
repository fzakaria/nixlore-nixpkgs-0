From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spleen: 2.2.0 -> 2.3.0
Date: Tue, 17 Nov 2026 17:29:07 +0000
Message-ID: <589593.patch.4f0d5ba39355@nixpkgs.nixlore.dev>
In-Reply-To: <589593@nixpkgs.nixlore.dev>
References: <589593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589593/commits/4f0d5ba39355214ddb1a23c3fd7f060ef1a24c0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spleen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spleen/package.nix b/pkgs/by-name/sp/spleen/package.nix
index 94ce3c0a035d..69b2c1c81e39 100644
--- a/pkgs/by-name/sp/spleen/package.nix
+++ b/pkgs/by-name/sp/spleen/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "spleen";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchurl {
     url = "https://github.com/fcambus/spleen/releases/download/${version}/spleen-${version}.tar.gz";
-    hash = "sha256-7EKSXGtW0hOMhisvlxR8hy5HL2dL8DQjQX2CegjWmok=";
+    hash = "sha256-e1cpqqg3jpmH7M25jGRBgKh13MIu5yWNi+N5Eji4egI=";
   };
 
   nativeBuildInputs = [ mkfontscale ];
