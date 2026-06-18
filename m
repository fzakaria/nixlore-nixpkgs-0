From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libratbag: 0.18 -> 0.18-unstable-2026-07-17
Date: Thu, 18 Jun 2026 15:11:31 +0000
Message-ID: <533006.patch.19cbf988a2c6@nixpkgs.nixlore.dev>
In-Reply-To: <533006@nixpkgs.nixlore.dev>
References: <533006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533006/commits/19cbf988a2c6cec9f0183b18433b32f5ad55c5e6
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libratbag/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libratbag/package.nix b/pkgs/by-name/li/libratbag/package.nix
index c919e6f1c7e1..ca4ee91b1385 100644
--- a/pkgs/by-name/li/libratbag/package.nix
+++ b/pkgs/by-name/li/libratbag/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libratbag";
-  version = "0.18";
+  version = "0.18-unstable-2026-07-17";
 
   src = fetchFromGitHub {
     owner = "libratbag";
     repo = "libratbag";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-dAWKDF5hegvKhUZ4JW2J/P9uSs4xNrZLNinhAff6NSc=";
+    rev = "03afbe49f30a4fd18d830530685804eb3bd57c39";
+    hash = "sha256-vlo3RfpLJQTw7P5Bmopl8vi4nDrY9OwNM6tVja+scq8=";
   };
 
   nativeBuildInputs = [
