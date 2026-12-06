From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eudev: 3.3.0 -> 3.3.1
Date: Sun, 06 Dec 2026 01:23:24 +0000
Message-ID: <598160.patch.6c94af583031@nixpkgs.nixlore.dev>
In-Reply-To: <598160@nixpkgs.nixlore.dev>
References: <598160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598160/commits/6c94af583031ec7310b200d338d979898958e8f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eudev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eu/eudev/package.nix b/pkgs/by-name/eu/eudev/package.nix
index 5fbb526aa158..9dc5de710458 100644
--- a/pkgs/by-name/eu/eudev/package.nix
+++ b/pkgs/by-name/eu/eudev/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eudev";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "eudev-project";
     repo = "eudev";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lPifXhj7fV1NJirOQCPF6JWigaY0B/OM7k/mBBUgfck=";
+    hash = "sha256-vPj81hm62iXI2t4+yZRTiot5zIzwX6UWd/09WOlS4I8=";
   };
 
   nativeBuildInputs = [
