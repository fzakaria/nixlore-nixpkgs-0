From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ncps: remove subPackages to build and check all sub-packages
Date: Fri, 05 Sep 2025 07:19:11 +0000
Message-ID: <440345.patch.c684ea3f2050@nixpkgs.nixlore.dev>
In-Reply-To: <440345@nixpkgs.nixlore.dev>
References: <440345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440345/commits/c684ea3f20508ecf461fc64d6c1ac85031556e3c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d211f7b57e290e3d8a0153ca09a0081290b911eb)
---
 pkgs/by-name/nc/ncps/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 910ed715dadf..58c49623c9cc 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -21,8 +21,6 @@ let
       "-X github.com/kalbasit/ncps/cmd.Version=v${finalAttrs.version}"
     ];
 
-    subPackages = [ "." ];
-
     vendorHash = "sha256-5QpzU+cy14cdR5Oi2vwA+BbMSTPMXlhyq9RpzbMsRZQ=";
     doCheck = true;
 
