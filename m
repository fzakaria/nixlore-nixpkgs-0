From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rain-bittorrent: 2.4.4 -> 2.4.5
Date: Fri, 06 Nov 2026 09:58:05 +0000
Message-ID: <583956.patch.3c9b9126f263@nixpkgs.nixlore.dev>
In-Reply-To: <583956@nixpkgs.nixlore.dev>
References: <583956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583956/commits/3c9b9126f26308d88564cef9e22cae198389cd87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rain-bittorrent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
index 2850301fa770..05231247fb13 100644
--- a/pkgs/by-name/ra/rain-bittorrent/package.nix
+++ b/pkgs/by-name/ra/rain-bittorrent/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rain";
-  version = "2.4.4";
+  version = "2.4.5";
 
   src = fetchFromGitHub {
     owner = "cenkalti";
     repo = "rain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+SiyqzEgdLYwgNCouprEFlv9eVW3H16p9K6cv8Oj4PQ=";
+    hash = "sha256-ZU++Ue/KrLorsXBvnEBzOl/P+D1V6/zMEVZ1m4pCY0A=";
   };
 
-  vendorHash = "sha256-6w3q6MZ0IdENKl7WpRdgAYIlOvmpbExURocpKPmwsDI=";
+  vendorHash = "sha256-JVsi3Wb7n+D9A4VmwbO8bYwWNsc6nmcKVhk/qzU14Gw=";
 
   meta = {
     description = "BitTorrent client and library in Go";
