From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: boost187 -> boost189
Date: Tue, 11 Nov 2025 00:25:48 +0000
Message-ID: <460515.patch.186f1b3fd624@nixpkgs.nixlore.dev>
In-Reply-To: <460515@nixpkgs.nixlore.dev>
References: <460515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460515/commits/186f1b3fd624e63c99fe0780a6abcc84008887e9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 794499affcfb..e4431d2da6d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6947,7 +6947,7 @@ with pkgs;
     boost189
     ;
 
-  boost = boost187;
+  boost = boost189;
 
   botanEsdm = botan3.override { withEsdm = true; };
 
