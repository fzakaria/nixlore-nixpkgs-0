From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] love: fix duplicate lua5_1 parameter
Date: Fri, 17 Oct 2025 14:38:01 +0000
Message-ID: <452947.patch.baca5858d76c@nixpkgs.nixlore.dev>
In-Reply-To: <452947@nixpkgs.nixlore.dev>
References: <452947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452947/commits/baca5858d76c92e1e0659130ad780dcf052f2579
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index b81096d6ed29..272852f08895 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -18,7 +18,6 @@
   libjpeg,
   libpng,
   libwebp,
-  lua5_1,
   mesa,
   xorg,
   zlib,
