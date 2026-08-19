From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] web-eid-app: 2.9.0 -> 2.10.0
Date: Wed, 19 Aug 2026 12:47:19 +0000
Message-ID: <554298.patch.464f0012ae56@nixpkgs.nixlore.dev>
In-Reply-To: <554298@nixpkgs.nixlore.dev>
References: <554298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554298/commits/464f0012ae5658bdc1a52145b98a412f8ebae5f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/web-eid-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/web-eid-app/package.nix b/pkgs/by-name/we/web-eid-app/package.nix
index 6d2ab154f29a..8c174b646f63 100644
--- a/pkgs/by-name/we/web-eid-app/package.nix
+++ b/pkgs/by-name/we/web-eid-app/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "web-eid-app";
-  version = "2.9.0";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "web-eid";
     repo = "web-eid-app";
     rev = "v${version}";
-    hash = "sha256-OZ5U/4UWtVvmHutx/BMLsGOImRlpkm9Hxk0SRvozaFM=";
+    hash = "sha256-wLZ6BABiukujKRAgwc6kHKSdXSsxxR9cdW5zSiP5zAE=";
     fetchSubmodules = true;
   };
 
