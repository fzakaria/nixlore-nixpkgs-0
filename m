From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kbdCompress: drop
Date: Fri, 15 Aug 2025 15:23:07 +0000
Message-ID: <434001.patch.b254ec74f985@nixpkgs.nixlore.dev>
In-Reply-To: <434001@nixpkgs.nixlore.dev>
References: <434001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434001/commits/b254ec74f985dfe84d79b01d860c61520105d5be
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 637744c55e31..9393666c7b85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12529,10 +12529,6 @@ with pkgs;
 
   kbibtex = libsForQt5.callPackage ../applications/office/kbibtex { };
 
-  kbdCompressed = callPackage ../by-name/kb/kbd/package.nix {
-    compress = true;
-  };
-
   kexi = libsForQt5.callPackage ../applications/office/kexi { };
 
   kiwix = libsForQt5.callPackage ../applications/misc/kiwix { };
