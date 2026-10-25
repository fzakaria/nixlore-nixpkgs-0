From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rain-bittorrent: 2.4.3 -> 2.4.4
Date: Sun, 25 Oct 2026 14:02:07 +0000
Message-ID: <578809.patch.5cfcd1232a29@nixpkgs.nixlore.dev>
In-Reply-To: <578809@nixpkgs.nixlore.dev>
References: <578809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578809/commits/5cfcd1232a29fe5c95b8a6b31fe43dc0926b99f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rain-bittorrent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
index 23994004123e..2850301fa770 100644
--- a/pkgs/by-name/ra/rain-bittorrent/package.nix
+++ b/pkgs/by-name/ra/rain-bittorrent/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rain";
-  version = "2.4.3";
+  version = "2.4.4";
 
   src = fetchFromGitHub {
     owner = "cenkalti";
     repo = "rain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ePfJzHIADWdA6615VDNfzeI3yZ8MlX4ng7/xBKLCCi0=";
+    hash = "sha256-+SiyqzEgdLYwgNCouprEFlv9eVW3H16p9K6cv8Oj4PQ=";
   };
 
-  vendorHash = "sha256-mPx6krthOC5HdR3B7E+WmtZepewwPdNCGPCS4MWhty4=";
+  vendorHash = "sha256-6w3q6MZ0IdENKl7WpRdgAYIlOvmpbExURocpKPmwsDI=";
 
   meta = {
     description = "BitTorrent client and library in Go";
