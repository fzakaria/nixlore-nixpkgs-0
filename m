From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-drive: 0.19.0 -> 0.20.0-preprod
Date: Sun, 26 Jul 2026 03:45:19 +0000
Message-ID: <545831.patch.8efb08471310@nixpkgs.nixlore.dev>
In-Reply-To: <545831@nixpkgs.nixlore.dev>
References: <545831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545831/commits/8efb08471310a23dd78ddddff0eca2cabb0ee29f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lasuite-drive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
index 24953084a2b8..bd3e8d509c75 100644
--- a/pkgs/by-name/la/lasuite-drive/package.nix
+++ b/pkgs/by-name/la/lasuite-drive/package.nix
@@ -7,13 +7,13 @@
   nixosTests,
 }:
 let
-  version = "0.19.0";
+  version = "0.20.0-preprod";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "drive";
     tag = "v${version}";
-    hash = "sha256-y9lvGYTIxpuTA0mFDl616JxX+RF5+5Ea8k/NWlLjrZk=";
+    hash = "sha256-4NrcvxaAzIJFyEt7d93ucEKXYx4hb2k/34aEYG7HbTs=";
   };
 
   meta = {
