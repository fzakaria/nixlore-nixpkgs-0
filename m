From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rain-bittorrent: 2.4.5 -> 2.5.1
Date: Sun, 29 Nov 2026 20:02:18 +0000
Message-ID: <595199.patch.f3a245712c64@nixpkgs.nixlore.dev>
In-Reply-To: <595199@nixpkgs.nixlore.dev>
References: <595199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595199/commits/f3a245712c6437820887f910320dfd9f2b8fd592
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rain-bittorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
index 05231247fb13..c4eda574d6fc 100644
--- a/pkgs/by-name/ra/rain-bittorrent/package.nix
+++ b/pkgs/by-name/ra/rain-bittorrent/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "rain";
-  version = "2.4.5";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "cenkalti";
     repo = "rain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZU++Ue/KrLorsXBvnEBzOl/P+D1V6/zMEVZ1m4pCY0A=";
+    hash = "sha256-ukQkC5lBrDIACvVZ25PFtYhMqD17YrRyQuTEmMDoN1o=";
   };
 
   vendorHash = "sha256-JVsi3Wb7n+D9A4VmwbO8bYwWNsc6nmcKVhk/qzU14Gw=";
