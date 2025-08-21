From: "ktechmidas" <daniel@ktechmidas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] chore: just build one
Date: Thu, 21 Aug 2025 07:44:33 +0000
Message-ID: <435503.patch.f29cc8528cc8@nixpkgs.nixlore.dev>
In-Reply-To: <435503@nixpkgs.nixlore.dev>
References: <435503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435503/commits/f29cc8528cc8b67510cb37a872d8f04ca17a37d0
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56c2fef0d881..5ea676505efd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13996,11 +13996,6 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  dashcore = callPackage ../applications/blockchains/dashcore {
-    withGui = false;
-    inherit (darwin) autoSignDarwinBinariesHook;
-  };
-
   elements = libsForQt5.callPackage ../applications/blockchains/elements {
     withGui = true;
     inherit (darwin) autoSignDarwinBinariesHook;
