From: "Haonan Chen" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: update 15.0.1 installer hash
Date: Sun, 29 Nov 2026 03:36:20 +0000
Message-ID: <594867.patch.13917fdde31a@nixpkgs.nixlore.dev>
In-Reply-To: <594867@nixpkgs.nixlore.dev>
References: <594867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594867/commits/13917fdde31a5f4a6d83787a1ac23352a388722a
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wolfram silently repackaged `Wolfram_15.0.1.sh` on 2026-11-24
(`Last-Modified: Tue, 24 Nov 2026 02:13:43 GMT`, size 7766434658 bytes,
SHA256 `6d14be0730bfb07e9de84173da93f4ac0a25c206f6669cdf6f19f8e664016f8d`,
with internally consistent Makeself payload MD5).

Update the SRI hash for `Wolfram_15.0.1.sh` in `versions.nix` accordingly.
---
 pkgs/by-name/ma/mathematica/versions.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mathematica/versions.nix b/pkgs/by-name/ma/mathematica/versions.nix
index f583158a94e9..c3e86166e1e5 100644
--- a/pkgs/by-name/ma/mathematica/versions.nix
+++ b/pkgs/by-name/ma/mathematica/versions.nix
@@ -15,7 +15,7 @@
     version = "15.0.1";
     lang = "en";
     language = "English";
-    hash = "sha256-VzK8CuOhk4sOO5CL4z3rfpY5631F2RN6c0Dh8cExeeg=";
+    hash = "sha256-bRS+BzC/sH6d6EFz2pP0rAolwgb2Zpzfbxn45mQBb40=";
     installer = "Wolfram_15.0.1.sh";
   }
   {
