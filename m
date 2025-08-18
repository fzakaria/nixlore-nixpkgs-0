From: "alina" <alina@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-awesome: 6.7.2 -> 7.0.1
Date: Mon, 18 Aug 2025 16:58:02 +0000
Message-ID: <434766.patch.193495faf974@nixpkgs.nixlore.dev>
In-Reply-To: <434766@nixpkgs.nixlore.dev>
References: <434766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434766/commits/193495faf974413f0ecead8bb3dad4c230274a37
X-GitHub-Login: alinarielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://fontawesome.com/changelog#v7-0-0
---
 pkgs/data/fonts/font-awesome/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix          | 3 ++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/font-awesome/default.nix b/pkgs/data/fonts/font-awesome/default.nix
index c12fe54b4412..2461436017e9 100644
--- a/pkgs/data/fonts/font-awesome/default.nix
+++ b/pkgs/data/fonts/font-awesome/default.nix
@@ -64,4 +64,8 @@ in
     version = "6.7.2";
     hash = "sha256-MaJG96kYj8ukJVyqOTDpkHH/eWr/ZlbVKk9AvJM7ub4=";
   };
+  v7 = font-awesome {
+    version = "7.0.1";
+    hash = "sha256-ucKE4euZf7teosY+6X0W1wDOdnlW1SRcZhQdBvvOY1s=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9f9a72f4029..7f00d4a43e11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11286,7 +11286,8 @@ with pkgs;
   font-awesome_4 = (callPackage ../data/fonts/font-awesome { }).v4;
   font-awesome_5 = (callPackage ../data/fonts/font-awesome { }).v5;
   font-awesome_6 = (callPackage ../data/fonts/font-awesome { }).v6;
-  font-awesome = font-awesome_6;
+  font-awesome_7 = (callPackage ../data/fonts/font-awesome { }).v7;
+  font-awesome = font-awesome_7;
 
   graphite-kde-theme = libsForQt5.callPackage ../data/themes/graphite-kde-theme { };
 
