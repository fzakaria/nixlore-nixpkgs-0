From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linuxPackages.rtl88x2bu: disable on kernel older than 5.11
Date: Mon, 08 Dec 2025 14:08:27 +0000
Message-ID: <468993.patch.f4e99cfc2817@nixpkgs.nixlore.dev>
In-Reply-To: <468993@nixpkgs.nixlore.dev>
References: <468993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468993/commits/f4e99cfc2817676c2c89360d379f1b2a1dd2b3e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b4efbec266c4fb7d510804f13c9bb720660dc40)
---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index f206d6101a37..66e151e7d8c6 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation {
       otavio
       claymorwan
     ];
+    broken = kernel.kernelOlder "5.11";
   };
 }
