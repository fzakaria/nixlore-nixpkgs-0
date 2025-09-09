From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] chunksync: add yayayayaka to maintainers
Date: Tue, 09 Sep 2025 12:17:14 +0000
Message-ID: <441448.patch.06820bc36f9b@nixpkgs.nixlore.dev>
In-Reply-To: <441448@nixpkgs.nixlore.dev>
References: <441448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441448/commits/06820bc36f9b47d5d8e8cdc1d08e768eec77bb8f
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 454bc0b6f8633d9ced60fda73a5ec44f856d9c2b)
---
 pkgs/by-name/ch/chunksync/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chunksync/package.nix b/pkgs/by-name/ch/chunksync/package.nix
index fe49a2747df1..be6909a7e9d5 100644
--- a/pkgs/by-name/ch/chunksync/package.nix
+++ b/pkgs/by-name/ch/chunksync/package.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation rec {
     homepage = "http://chunksync.florz.de/";
     license = lib.licenses.gpl2Plus;
     platforms = with lib.platforms; linux;
+    maintainers = with lib.maintainers; [ yayayayaka ];
   };
 }
