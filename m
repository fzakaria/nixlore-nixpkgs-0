From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nv-codec-headers-13: init at 13.1.15.0
Date: Mon, 28 Sep 2026 14:41:10 +0000
Message-ID: <567893.patch.69087d73584b@nixpkgs.nixlore.dev>
In-Reply-To: <567893@nixpkgs.nixlore.dev>
References: <567893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567893/commits/69087d73584bedce2a32e64932ed96cb85483159
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/nv/nv-codec-headers/package.nix | 1 +
 pkgs/by-name/nv/nv-codec-headers/sources.nix | 4 ++++
 pkgs/top-level/all-packages.nix              | 1 +
 3 files changed, 6 insertions(+)

diff --git a/pkgs/by-name/nv/nv-codec-headers/package.nix b/pkgs/by-name/nv/nv-codec-headers/package.nix
index b1ae8cf85eb5..43bde1a51de9 100644
--- a/pkgs/by-name/nv/nv-codec-headers/package.nix
+++ b/pkgs/by-name/nv/nv-codec-headers/package.nix
@@ -15,6 +15,7 @@ let
       "10" = sources.nv-codec-headers-10;
       "11" = sources.nv-codec-headers-11;
       "12" = sources.nv-codec-headers-12;
+      "13" = sources.nv-codec-headers-13;
     }
     .${majorVersion};
 in
diff --git a/pkgs/by-name/nv/nv-codec-headers/sources.nix b/pkgs/by-name/nv/nv-codec-headers/sources.nix
index cc3d1bce5a61..084818e60c1a 100644
--- a/pkgs/by-name/nv/nv-codec-headers/sources.nix
+++ b/pkgs/by-name/nv/nv-codec-headers/sources.nix
@@ -39,4 +39,8 @@ in
     version = "12.1.14.0";
     hash = "sha256-WJYuFmMGSW+B32LwE7oXv/IeTln6TNEeXSkquHh85Go=";
   };
+  nv-codec-headers-13 = nv-codec-headers-template {
+    version = "13.1.15.0";
+    hash = "sha256-Kr+V64F4cnfprTC9mUqClabGcH2iwWWT9wbqLbmKV4c=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e47b09622659..c96ca2fe0485 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6205,6 +6205,7 @@ with pkgs;
   nv-codec-headers-10 = nv-codec-headers.override { majorVersion = "10"; };
   nv-codec-headers-11 = nv-codec-headers.override { majorVersion = "11"; };
   nv-codec-headers-12 = nv-codec-headers.override { majorVersion = "12"; };
+  nv-codec-headers-13 = nv-codec-headers.override { majorVersion = "13"; };
 
   nvidiaCtkPackages = recurseIntoAttrs (
     callPackage ../by-name/nv/nvidia-container-toolkit/packages.nix { }
