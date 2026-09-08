From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-compass: 1.49.15 -> 1.50.0
Date: Tue, 08 Sep 2026 04:18:58 +0000
Message-ID: <561139.patch.199562f9c279@nixpkgs.nixlore.dev>
In-Reply-To: <561139@nixpkgs.nixlore.dev>
References: <561139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561139/commits/199562f9c27947cdb8977fb5d21ba7af2dd61c18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-compass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 31b2dbb68a42..03b84e869b1a 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -52,7 +52,7 @@
 
 let
   pname = "mongodb-compass";
-  version = "1.49.15";
+  version = "1.50.0";
 
   selectSystem =
     attrs:
@@ -66,8 +66,8 @@ let
       }
     }";
     hash = selectSystem {
-      x86_64-linux = "sha256-dYZHCW4wMCZ08vmlnOEx3MKy4XDomnSO7UCiNU5a2Vs=";
-      aarch64-darwin = "sha256-8kT0gmUrf8QGpKsKXOqJLU3yKPWmLsrKjkrOnM2knJo=";
+      x86_64-linux = "sha256-lZ78YAjY3tZv8fdxlh0uFAEtzcV6u8+Jf6jugobzvLA=";
+      aarch64-darwin = "sha256-2yih0zGO6XTH6n+bbuYXEuIkQxo4BKJS1Yrk0uwKwc0=";
     };
   };
 
