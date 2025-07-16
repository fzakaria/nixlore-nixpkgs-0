From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: 0-unstable-2025-07-02 -> 0-unstable-2025-07-15
Date: Wed, 16 Jul 2025 04:40:21 +0000
Message-ID: <425681.patch.88924b596a60@nixpkgs.nixlore.dev>
In-Reply-To: <425681@nixpkgs.nixlore.dev>
References: <425681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425681/commits/88924b596a6053d8da0d06cf1aecd05e00bb1559
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index 4ea3c37c46db..7f358d13deda 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -21,12 +21,12 @@
 
 rustPlatform.buildRustPackage {
   pname = "crosvm";
-  version = "0-unstable-2025-07-02";
+  version = "0-unstable-2025-07-15";
 
   src = fetchgit {
     url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
-    rev = "0435ecd305e4a4f9f4110cfe7d94a6ff906d2f5d";
-    hash = "sha256-NZezC/XZwWivJsmVUkcncVonJM5jRZottRGO+I0KhIY=";
+    rev = "940eaae7246300bb01e1efb8c3d21ea93e0e63cd";
+    hash = "sha256-UD2/mGZ9eBxYcf7QR+SATooxxdo9dG9U4DSSF5u8s4Y=";
     fetchSubmodules = true;
   };
 
