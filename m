From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplescreenrecorder: 0.4.4-unstable-2025-12-28 -> 0.4.4-unstable-2026-05-23
Date: Tue, 26 May 2026 08:39:15 +0000
Message-ID: <524364.patch.8c69f5bd1a72@nixpkgs.nixlore.dev>
In-Reply-To: <524364@nixpkgs.nixlore.dev>
References: <524364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524364/commits/8c69f5bd1a723f199fd67550710852ccb4533bac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplescreenrecorder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simplescreenrecorder/package.nix b/pkgs/by-name/si/simplescreenrecorder/package.nix
index e04c684a35b2..be8539bffd13 100644
--- a/pkgs/by-name/si/simplescreenrecorder/package.nix
+++ b/pkgs/by-name/si/simplescreenrecorder/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation {
   pname = "simplescreenrecorder";
-  version = "0.4.4-unstable-2025-12-28";
+  version = "0.4.4-unstable-2026-05-23";
 
   src = fetchFromGitHub {
     owner = "MaartenBaert";
     repo = "ssr";
-    rev = "d790385b49de937976165d6feb39414c75ad6a3d";
-    hash = "sha256-QfFK43iwtwZvTRbxNXiphcsxhn/ofllGX993XppiRBw=";
+    rev = "ad99c7e855794888101aea2f119cdab1d4aa3073";
+    hash = "sha256-Slfte4K1VEUWIWFp7D49SRNEMZY+VVHTWzf966MUR4E=";
   };
 
   cmakeFlags = [
