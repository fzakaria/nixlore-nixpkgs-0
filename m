From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anyrun: 0-unstable-2025-08-18 -> 25.9.0.pre-release.1-unstable-2025-08-19
Date: Wed, 27 Aug 2025 12:13:27 +0000
Message-ID: <437491.patch.9d57e9f6f010@nixpkgs.nixlore.dev>
In-Reply-To: <437491@nixpkgs.nixlore.dev>
References: <437491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437491/commits/9d57e9f6f0101a3a35c29fffcc5930faa6f041c7
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyrun/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anyrun/package.nix b/pkgs/by-name/an/anyrun/package.nix
index 8dba1aa5d24e..f42638bf78b8 100644
--- a/pkgs/by-name/an/anyrun/package.nix
+++ b/pkgs/by-name/an/anyrun/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "anyrun";
-  version = "0-unstable-2025-08-18";
+  version = "25.9.0.pre-release.1-unstable-2025-08-19";
 
   src = fetchFromGitHub {
     owner = "anyrun-org";
     repo = "anyrun";
-    rev = "bed987ed5dec0b29865b973ad4fce04c5da2ea21";
-    hash = "sha256-2iAIrSC4ubTCEM5BeC+R7dywkj9CAV0K6vHbqxCcCtA=";
+    rev = "af1ffe4f17921825ff2a773995604dce2b2df3cd";
+    hash = "sha256-PKxVhfjd2AlzTopuVEx5DJMC4R7LnM5NIoMmirKMsKI=";
   };
 
-  cargoHash = "sha256-n+UJzx80JAQ4hqdk7OjyvSsCYql9I6yKLA5ab9iS9vQ=";
+  cargoHash = "sha256-KpAnfytTtCJunhpk9exv8LYtF8mKDGFUUbsPP47M+Kk=";
 
   strictDeps = true;
   enableParallelBuilding = true;
