From: "BloodstainedOath" <188985427+BloodstainedOath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update mangayomi to latest version
Date: Sun, 28 Sep 2025 08:07:04 +0000
Message-ID: <446851.patch.c2fb1c314fc1@nixpkgs.nixlore.dev>
In-Reply-To: <446851@nixpkgs.nixlore.dev>
References: <446851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446851/commits/c2fb1c314fc1bc07ee731f04650e774e3c66a7b2
X-GitHub-Login: BloodstainedOath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index b093d409157c..bdf82bfab403 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -13,7 +13,7 @@
 
 let
   pname = "mangayomi";
-  version = "0.6.35";
+  version = "0.6.5";
 
   src = fetchFromGitHub {
     owner = "kodjodevf";
