From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-drive: 0.18.0 -> 0.18.0-preprod
Date: Tue, 02 Jun 2026 14:18:36 +0000
Message-ID: <527152.patch.ea6b6949218c@nixpkgs.nixlore.dev>
In-Reply-To: <527152@nixpkgs.nixlore.dev>
References: <527152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527152/commits/ea6b6949218cdf17f903db91e8f2cde19ca5f593
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-drive/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
index 61d77e62b6a8..9d2f9b59d879 100644
--- a/pkgs/by-name/la/lasuite-drive/package.nix
+++ b/pkgs/by-name/la/lasuite-drive/package.nix
@@ -7,7 +7,7 @@
   nixosTests,
 }:
 let
-  version = "0.18.0";
+  version = "0.18.0-preprod";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
