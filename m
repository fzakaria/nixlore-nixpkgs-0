From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicacy: 3.3.0 -> 3.3.1
Date: Tue, 17 Nov 2026 19:51:14 +0000
Message-ID: <589623.patch.3ccd362eb12a@nixpkgs.nixlore.dev>
In-Reply-To: <589623@nixpkgs.nixlore.dev>
References: <589623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589623/commits/3ccd362eb12a2781bc9f2c4e7a599faa642d4cd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicacy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duplicacy/package.nix b/pkgs/by-name/du/duplicacy/package.nix
index 34a7f1e5b62f..4088ef3a76c3 100644
--- a/pkgs/by-name/du/duplicacy/package.nix
+++ b/pkgs/by-name/du/duplicacy/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "duplicacy";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "gilbertchen";
     repo = "duplicacy";
     rev = "v${version}";
-    hash = "sha256-Alx82nweg9UrOoZfJv/YODKhr6PweLTw0ATL1koOIQs=";
+    hash = "sha256-WxCbKIgGKDughloRWXGqj/IPKVOhpFmYOjJyoiEb6Yk=";
   };
 
   vendorHash = "sha256-PxzwISwBGUte4cyCMxmL1K0iuHvutC51uBo2PX91kWA=";
