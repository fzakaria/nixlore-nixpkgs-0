From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhsts: bump hsts list
Date: Sun, 21 Jun 2026 17:39:51 +0000
Message-ID: <533975.patch.cee0d1c92a59@nixpkgs.nixlore.dev>
In-Reply-To: <533975@nixpkgs.nixlore.dev>
References: <533975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533975/commits/cee0d1c92a5929bc21799bdd80d37a08cc295891
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c5da2447c9b25ef968e69f3305993c3b2c7c37ab)
---
 pkgs/by-name/li/libhsts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhsts/package.nix b/pkgs/by-name/li/libhsts/package.nix
index 9546b652d021..b5d9fae0bb2a 100644
--- a/pkgs/by-name/li/libhsts/package.nix
+++ b/pkgs/by-name/li/libhsts/package.nix
@@ -9,11 +9,11 @@
   python3,
 }:
 let
-  chromium_version = "140.0.7324.1";
+  chromium_version = "151.0.7891.2";
 
   hsts_list = fetchurl {
     url = "https://raw.github.com/chromium/chromium/${chromium_version}/net/http/transport_security_state_static.json";
-    hash = "sha256-XV3yZA3Ai4It7S/y4V0h+UtKm8SXm6x1hlITD7jGY9I=";
+    hash = "sha256-YuiotSk0Lf3IHz/UjgCmU/brdB1lszob6DN4DXyjiWU=";
   };
 
 in
