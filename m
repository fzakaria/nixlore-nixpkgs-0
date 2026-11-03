From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eudev: 3.2.15 -> 3.3.0
Date: Tue, 03 Nov 2026 11:14:50 +0000
Message-ID: <582640.patch.6958830534b9@nixpkgs.nixlore.dev>
In-Reply-To: <582640@nixpkgs.nixlore.dev>
References: <582640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582640/commits/6958830534b95daeb8724eb7db1e7a1138fa30d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eudev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eu/eudev/package.nix b/pkgs/by-name/eu/eudev/package.nix
index dd3a2e16b1a1..5fbb526aa158 100644
--- a/pkgs/by-name/eu/eudev/package.nix
+++ b/pkgs/by-name/eu/eudev/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eudev";
-  version = "3.2.15";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "eudev-project";
     repo = "eudev";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dhMfdC/AOUsrd+QlhEnxTWDnt4jQRTtU/muTjY9F12M=";
+    hash = "sha256-lPifXhj7fV1NJirOQCPF6JWigaY0B/OM7k/mBBUgfck=";
   };
 
   nativeBuildInputs = [
