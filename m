From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linuxPackages.rtl88x2bu: disable on kernel older than 5.11
Date: Thu, 04 Dec 2025 22:32:35 +0000
Message-ID: <467938.patch.9b4efbec266c@nixpkgs.nixlore.dev>
In-Reply-To: <467938@nixpkgs.nixlore.dev>
References: <467938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467938/commits/9b4efbec266c4fb7d510804f13c9bb720660dc40
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
