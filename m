From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-pgrx_0_19_4: init at 0.19.4
Date: Wed, 25 Nov 2026 01:03:14 +0000
Message-ID: <592762.patch.56db93a7c022@nixpkgs.nixlore.dev>
In-Reply-To: <592762@nixpkgs.nixlore.dev>
References: <592762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592762/commits/56db93a7c0228a60de82aa4ae0052c90dc4b291b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7787187d59e002080a92e4015a0faa8b8a8f8a9)
---
 pkgs/development/tools/rust/cargo-pgrx/pinned.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                   | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
index 3173adc335ab..cda44b2eb2c6 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
@@ -35,4 +35,10 @@
     hash = "sha256-D4rkD+Koetd5dc91RxO+R1v2km/DVb4HMhowK2hdyNY=";
     cargoHash = "sha256-qUCQRbzA4me1lkNNO2kQtW4DOjiHTTrhmUnLkJ91QrY=";
   };
+
+  cargo-pgrx_0_19_4 = {
+    version = "0.19.4";
+    hash = "sha256-ePwf0BrzjZGlYda8OBIZ15QBTtbDEu7I69lF/llA1v4=";
+    cargoHash = "sha256-ZUxcx6AXzv5IahiKl3YfqPh9A9PL/QbL6qcGBdp/hNc=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c08b2480ee3..7d8807583952 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3728,6 +3728,7 @@ with pkgs;
     cargo-pgrx_0_18_0
     cargo-pgrx_0_19_0
     cargo-pgrx_0_19_1
+    cargo-pgrx_0_19_4
     cargo-pgrx
     ;
 
