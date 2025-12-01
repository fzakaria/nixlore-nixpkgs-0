From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kfilt: 0.0.8 -> 1.0.0
Date: Mon, 01 Dec 2025 07:31:07 +0000
Message-ID: <466757.patch.5520b0b50f75@nixpkgs.nixlore.dev>
In-Reply-To: <466757@nixpkgs.nixlore.dev>
References: <466757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466757/commits/5520b0b50f75c5f6c29bf129fbfbc00e4e991574
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kf/kfilt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kf/kfilt/package.nix b/pkgs/by-name/kf/kfilt/package.nix
index fe6f315e8fe2..03fbb935802f 100644
--- a/pkgs/by-name/kf/kfilt/package.nix
+++ b/pkgs/by-name/kf/kfilt/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "kfilt";
-  version = "0.0.8";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "ryane";
     repo = "kfilt";
     rev = "v${version}";
-    hash = "sha256-TUhZKf4fJyJF/qDmvs4jqAMVTXN4MXE+YLc4FcOVlwo=";
+    hash = "sha256-2lPYrztj2SFnfQ10Y6xKtWq2wekqYT5lF4VPLjS1pXs=";
   };
 
-  vendorHash = "sha256-c77CzpE9cPyobt87uO0QlkKD+xC/tM7wOy4orM62tnI=";
+  vendorHash = "sha256-TR6DZ8jV2InNT0IkFurESWT+2F4NDy2lRYhAMy0/h5c=";
 
   subPackages = [ "." ];
 
