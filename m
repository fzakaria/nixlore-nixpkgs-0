From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gpclient, gpauth: add booxter as maintainer
Date: Sun, 14 Dec 2025 18:45:13 +0000
Message-ID: <470816.patch.7e0afac3ea4e@nixpkgs.nixlore.dev>
In-Reply-To: <470816@nixpkgs.nixlore.dev>
References: <470816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470816/commits/7e0afac3ea4ee5cd4c8157a76f8d90a89a62a3a2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the package for headless linux connectivity for my work and am
interested in maintaining the packages.
---
 pkgs/by-name/gp/gpauth/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index 7890ec51401c..8a50d6736bfc 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -53,6 +53,7 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       binary-eater
+      booxter
       m1dugh
     ];
     platforms = with lib.platforms; linux ++ darwin;
