From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rain-bittorrent: 2.4.1 -> 2.4.3
Date: Tue, 13 Oct 2026 19:47:17 +0000
Message-ID: <573737.patch.461d5c7d77c7@nixpkgs.nixlore.dev>
In-Reply-To: <573737@nixpkgs.nixlore.dev>
References: <573737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573737/commits/461d5c7d77c7b0a9b567ddff4cee9983162262ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rain-bittorrent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
index 14a68cda6be8..23994004123e 100644
--- a/pkgs/by-name/ra/rain-bittorrent/package.nix
+++ b/pkgs/by-name/ra/rain-bittorrent/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rain";
-  version = "2.4.1";
+  version = "2.4.3";
 
   src = fetchFromGitHub {
     owner = "cenkalti";
     repo = "rain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fP2/hM38h/l5cMxmATaUH0e5BtU8fZHYNeS0k3YOtTo=";
+    hash = "sha256-ePfJzHIADWdA6615VDNfzeI3yZ8MlX4ng7/xBKLCCi0=";
   };
 
-  vendorHash = "sha256-6snNcBOkFz4vLi/53N+64OMGa8M+JIbxOXl20NBUXCs=";
+  vendorHash = "sha256-mPx6krthOC5HdR3B7E+WmtZepewwPdNCGPCS4MWhty4=";
 
   meta = {
     description = "BitTorrent client and library in Go";
