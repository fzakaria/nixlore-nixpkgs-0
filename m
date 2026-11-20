From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-pgrx_0_19_1: init at 0.19.1
Date: Fri, 20 Nov 2026 22:24:38 +0000
Message-ID: <591040.patch.55c742e96bb6@nixpkgs.nixlore.dev>
In-Reply-To: <591040@nixpkgs.nixlore.dev>
References: <591040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591040/commits/55c742e96bb63b70d31517ad3f18688990899f65
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code, Opus 5.5
---
 pkgs/development/tools/rust/cargo-pgrx/pinned.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                   | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
index 954a72fcc8d5..3173adc335ab 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
@@ -29,4 +29,10 @@
     hash = "sha256-1OTE+mPtR9vaJhVGvq9X3fNd1nRoedoABUaVGQvFwNU=";
     cargoHash = "sha256-dTfbgc6pGLP3s9y3zfIk97XUkPiLngdIoilIX7UM4W8=";
   };
+
+  cargo-pgrx_0_19_1 = {
+    version = "0.19.1";
+    hash = "sha256-D4rkD+Koetd5dc91RxO+R1v2km/DVb4HMhowK2hdyNY=";
+    cargoHash = "sha256-qUCQRbzA4me1lkNNO2kQtW4DOjiHTTrhmUnLkJ91QrY=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87b3a598acfc..aec8110242de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3751,6 +3751,7 @@ with pkgs;
     cargo-pgrx_0_17_0
     cargo-pgrx_0_18_0
     cargo-pgrx_0_19_0
+    cargo-pgrx_0_19_1
     cargo-pgrx
     ;
 
